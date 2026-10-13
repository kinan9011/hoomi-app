import 'dart:math' as math;

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/items/data/item_form_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/items/ui/item_form_screen.dart';
import 'package:hoomi_app/features/items/ui/widgets/item_attachment_sheet.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _FakeItemsRepository extends ItemsRepository {
  _FakeItemsRepository() : super(Dio());
}

class _TestItemFormController extends ItemFormController {
  _TestItemFormController({
    required super.args,
    required ItemFormState initialState,
  }) : super(repository: _FakeItemsRepository(), cancelToken: CancelToken()) {
    state = initialState;
  }

  @override
  Future<void> load() async {}
}

class _TestTaxonomyController extends TaxonomyController {
  _TestTaxonomyController()
    : super(
        locationsRepository: LocationsRepository(Dio()),
        tagsRepository: TagsRepository(Dio()),
        cancelToken: CancelToken(),
      ) {
    state = const TaxonomyState(
      locationTree: [
        LocationTreeNode(id: 'loc-1', name: 'Werkstatt im Keller links'),
      ],
      tags: [],
      locationsStatus: TaxonomyLoadStatus.loaded,
      tagsStatus: TaxonomyLoadStatus.loaded,
      isRefreshing: false,
      mutationStatus: TaxonomyMutationStatus.idle,
      expandedLocationIds: <String>{},
    );
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

final _t = DateTime.parse('2026-05-01T08:30:00.000Z');

/// Fails when any laid-out text of 4+ characters was squeezed narrower than
/// roughly four glyphs (the "one letter per line" bug).
void expectNoSqueezedText(WidgetTester tester) {
  for (final paragraph
      in tester.allRenderObjects.whereType<RenderParagraph>()) {
    if (!paragraph.hasSize || paragraph.size.isEmpty) continue;
    final text = paragraph.text.toPlainText().trim();
    if (text.runes.length < 4) continue;
    final natural = paragraph.getMaxIntrinsicWidth(double.infinity);
    final glyph = paragraph.textScaler.scale(
      paragraph.text.style?.fontSize ?? 14,
    );
    final minWidth = math.min(natural, glyph * 4);
    expect(
      paragraph.size.width,
      greaterThanOrEqualTo(minWidth - 1),
      reason: '"$text" squeezed to ${paragraph.size.width}px',
    );
  }
}

Future<_TestItemFormController Function()> _pumpForm(
  WidgetTester tester, {
  required Locale locale,
  required ItemFormArgs args,
  required ItemFormState state,
  Size size = const Size(320, 640),
  double textScale = 2.0,
  bool pushed = false,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  // autoDispose: re-opening the form must get a fresh controller.
  late _TestItemFormController controller;
  final form = ItemFormScreen(args: args);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        itemFormControllerProvider(args).overrideWith(
          (ref) => controller = _TestItemFormController(
            args: args,
            initialState: state,
          ),
        ),
        taxonomyControllerProvider.overrideWith(
          (ref) => _TestTaxonomyController(),
        ),
        currentBaseUrlProvider.overrideWithValue('https://hoomi.test'),
      ],
      child: MaterialApp(
        locale: locale,
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        home: pushed
            ? Builder(
                builder: (context) => Scaffold(
                  body: Center(
                    child: TextButton(
                      onPressed: () => Navigator.of(
                        context,
                      ).push(MaterialPageRoute<void>(builder: (_) => form)),
                      child: const Text('open'),
                    ),
                  ),
                ),
              )
            : form,
      ),
    ),
  );
  await tester.pumpAndSettle();
  if (pushed) {
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }
  return () => controller;
}

ItemFormState _richState(ItemFormArgs args) {
  return ItemFormState.initial(args).copyWith(
    status: ItemFormStatus.ready,
    itemId: args.itemId,
    name: 'Akku-Bohrschrauber mit Zubehörkoffer',
    locationId: 'loc-1',
    quantityText: '1',
    itemType: 'consumable',
    customFields: const [
      ItemCustomField(
        type: 'text',
        name: 'Garantiebedingungen',
        textValue: 'x',
      ),
      ItemCustomField(type: 'boolean', name: 'Versichert', booleanValue: true),
    ],
    queuedMediaByCategory: const {
      'photo': [
        ItemMediaUploadDraft(
          name: 'sehr_langer_dateiname_vom_handy_2026.jpg',
          filePath: '',
          type: 'photo',
          draftId: 'd1',
        ),
      ],
    },
    savedAttachments: [
      ItemAttachment(
        id: 'att-1',
        createdAt: _t,
        updatedAt: _t,
        type: 'manual',
        path: '/m',
        title: 'Bedienungsanleitung_Bohrschrauber.pdf',
        mimeType: 'application/pdf',
      ),
    ],
    validationErrors: const ItemFormValidationErrors({
      ItemFormField.value: ItemFormValidationError.invalidNumber,
      ItemFormField.quantity: ItemFormValidationError.invalidWholeNumber,
    }),
  );
}

void main() {
  const locales = [Locale('en'), Locale('de'), Locale('ar')];

  for (final locale in locales) {
    group('item form at 320dp, text x2, ${locale.languageCode}', () {
      testWidgets('create form lays out without squeezed text', (tester) async {
        const args = ItemFormArgs.create();
        await _pumpForm(
          tester,
          locale: locale,
          args: args,
          state: ItemFormState.initial(
            args,
          ).copyWith(status: ItemFormStatus.ready),
        );

        expect(tester.takeException(), isNull);
        expectNoSqueezedText(tester);
        // Sticky save button sits outside the scroll view.
        expect(find.byKey(const ValueKey('item-form-save')), findsOneWidget);
      });

      testWidgets('edit form with attachments, fields and errors', (
        tester,
      ) async {
        const args = ItemFormArgs.edit('item-1');
        await _pumpForm(
          tester,
          locale: locale,
          args: args,
          state: _richState(args),
        );
        expect(tester.takeException(), isNull);
        expectNoSqueezedText(tester);

        // Open the identification and custom-field sections and the
        // add-field row (type chips + buttons).
        final l10n = await AppLocalizations.delegate.load(locale);
        // Identification starts collapsed; custom fields start open
        // because the item has some.
        await tester.ensureVisible(
          find.text(l10n.itemFormSectionIdentification),
        );
        await tester.tap(find.text(l10n.itemFormSectionIdentification));
        await tester.pumpAndSettle();
        expect(find.text(l10n.itemFormAssetIdLabel), findsWidgets);
        await tester.ensureVisible(find.text(l10n.itemFormAddField));
        await tester.tap(find.text(l10n.itemFormAddField));
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expectNoSqueezedText(tester);
      });

      testWidgets('attachment category sheet', (tester) async {
        const args = ItemFormArgs.create();
        await _pumpForm(
          tester,
          locale: locale,
          args: args,
          state: ItemFormState.initial(
            args,
          ).copyWith(status: ItemFormStatus.ready),
        );
        final l10n = await AppLocalizations.delegate.load(locale);
        await tester.ensureVisible(find.text(l10n.itemFormAddAttachment));
        await tester.tap(find.text(l10n.itemFormAddAttachment));
        await tester.pumpAndSettle();

        expect(find.text(l10n.attachmentCategoryReceipt), findsOneWidget);
        expect(tester.takeException(), isNull);
        expectNoSqueezedText(tester);
      });
    });
  }

  testWidgets('attachment sheet rows fold actions into a menu when narrow', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('de'),
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: const TextScaler.linear(2)),
          child: child!,
        ),
        home: Scaffold(
          body: ItemAttachmentSheet(
            attachments: [
              ItemAttachment(
                id: 'a',
                createdAt: _t,
                updatedAt: _t,
                type: 'manual',
                path: '/m',
                title: 'Bedienungsanleitung.pdf',
                mimeType: 'application/pdf',
              ),
            ],
            onPreview: (_) {},
            onDelete: (_) {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byIcon(Icons.more_vert), findsOneWidget);
    expectNoSqueezedText(tester);
  });

  testWidgets('tablet width uses two columns', (tester) async {
    const args = ItemFormArgs.create();
    await _pumpForm(
      tester,
      locale: const Locale('en'),
      args: args,
      state: ItemFormState.initial(args).copyWith(status: ItemFormStatus.ready),
      size: const Size(1024, 768),
      textScale: 1,
    );
    final name = tester.getTopLeft(find.text('Item Name'));
    final purchase = tester.getTopLeft(find.text('Purchase'));
    expect(purchase.dx, greaterThan(name.dx + 300));
    expect(tester.takeException(), isNull);
  });

  testWidgets('back with unsaved changes asks before discarding', (
    tester,
  ) async {
    const args = ItemFormArgs.create();
    await _pumpForm(
      tester,
      locale: const Locale('en'),
      args: args,
      state: ItemFormState.initial(args).copyWith(status: ItemFormStatus.ready),
      size: const Size(400, 800),
      textScale: 1,
      pushed: true,
    );

    // Untouched form: back just leaves.
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('open'), findsOneWidget);

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).first, 'Drill');
    await tester.pump();
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    expect(find.text('Discard changes?'), findsOneWidget);
    await tester.tap(find.text('Keep editing'));
    await tester.pumpAndSettle();
    expect(find.text('Create Item'), findsWidgets);

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Discard'));
    await tester.pumpAndSettle();
    expect(find.text('open'), findsOneWidget);
  });

  testWidgets('saved attachment delete asks for confirmation', (tester) async {
    const args = ItemFormArgs.edit('item-1');
    final controller = await _pumpForm(
      tester,
      locale: const Locale('en'),
      args: args,
      state: _richState(
        args,
      ).copyWith(validationErrors: const ItemFormValidationErrors()),
      size: const Size(400, 800),
      textScale: 1,
    );

    final delete = find.byTooltip('Delete attachment').last;
    await tester.ensureVisible(delete);
    await tester.tap(delete);
    await tester.pumpAndSettle();

    expect(find.text('Delete attachment?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(controller().state.savedAttachments, hasLength(1));
  });
}
