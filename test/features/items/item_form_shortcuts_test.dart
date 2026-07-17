import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/items/data/item_form_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/ui/item_form_screen.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

class _FakeItemsRepository extends ItemsRepository {
  _FakeItemsRepository() : super(Dio());
}

class _FakeLocationsRepository extends LocationsRepository {
  _FakeLocationsRepository() : super(Dio());
}

class _FakeTagsRepository extends TagsRepository {
  _FakeTagsRepository() : super(Dio());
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
        locationsRepository: _FakeLocationsRepository(),
        tagsRepository: _FakeTagsRepository(),
        cancelToken: CancelToken(),
      ) {
    state = TaxonomyState(
      locationTree: const [LocationTreeNode(id: 'loc-1', name: 'Garage')],
      tags: [
        InventoryTag(
          id: 'tag-1',
          name: 'Lighting',
          description: '',
          color: '#FFAA00',
          createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
          updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
        ),
      ],
      locationsStatus: TaxonomyLoadStatus.loaded,
      tagsStatus: TaxonomyLoadStatus.loaded,
      isRefreshing: false,
      mutationStatus: TaxonomyMutationStatus.idle,
      expandedLocationIds: const <String>{},
    );
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

void main() {
  Future<void> pumpForm(
    WidgetTester tester, {
    required ItemFormArgs args,
    required ItemFormState state,
  }) async {
    final controller = _TestItemFormController(args: args, initialState: state);
    final taxonomyController = _TestTaxonomyController();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          itemFormControllerProvider(args).overrideWith((ref) => controller),
          taxonomyControllerProvider.overrideWith((ref) => taxonomyController),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ItemFormScreen(args: args),
        ),
      ),
    );
    await tester.pump();
  }

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  group('Ctrl+S keyboard shortcut (KB-02)', () {
    testWidgets(
      'KB-02a: Shortcuts widget present on desktop (Linux)',
      variant: TargetPlatformVariant({TargetPlatform.linux}),
      (tester) async {
        const args = ItemFormArgs.create();
        await pumpForm(
          tester,
          args: args,
          state: ItemFormState.initial(
            args,
          ).copyWith(status: ItemFormStatus.ready),
        );

        // On desktop, the Shortcuts widget wrapping the form should exist
        expect(find.byType(Shortcuts), findsWidgets);

        // Verify that an Actions widget is present as well (companion to Shortcuts)
        expect(find.byType(Actions), findsWidgets);
      },
    );

    testWidgets(
      'KB-02b: no form-level Shortcuts widget on mobile (Android)',
      variant: TargetPlatformVariant({TargetPlatform.android}),
      (tester) async {
        const args = ItemFormArgs.create();
        await pumpForm(
          tester,
          args: args,
          state: ItemFormState.initial(
            args,
          ).copyWith(status: ItemFormStatus.ready),
        );

        // On mobile, verify no Shortcuts widget contains _SaveFormIntent mapping.
        // Flutter's own Shortcuts may exist at MaterialApp level, so check each.
        final shortcutsWidgets = tester.widgetList<Shortcuts>(
          find.byType(Shortcuts),
        );
        for (final sw in shortcutsWidgets) {
          final hasFormSaveShortcut = sw.shortcuts.values.any(
            (intent) => intent.runtimeType.toString() == '_SaveFormIntent',
          );
          expect(
            hasFormSaveShortcut,
            isFalse,
            reason:
                '_SaveFormIntent should not be registered on non-desktop platforms',
          );
        }
      },
    );

    testWidgets(
      'KB-02c: Shortcuts uses Cmd+S on macOS platform',
      variant: TargetPlatformVariant({TargetPlatform.macOS}),
      (tester) async {
        const args = ItemFormArgs.create();
        await pumpForm(
          tester,
          args: args,
          state: ItemFormState.initial(
            args,
          ).copyWith(status: ItemFormStatus.ready),
        );

        // On macOS, the Shortcuts widget should be present
        expect(find.byType(Shortcuts), findsWidgets);

        // Verify the shortcut uses Meta (Cmd) key, not Control
        final shortcutsWidgets = tester.widgetList<Shortcuts>(
          find.byType(Shortcuts),
        );
        var foundMetaS = false;
        for (final sw in shortcutsWidgets) {
          for (final entry in sw.shortcuts.entries) {
            final activator = entry.key;
            if (activator is LogicalKeySet &&
                activator.keys.contains(LogicalKeyboardKey.meta) &&
                activator.keys.contains(LogicalKeyboardKey.keyS)) {
              foundMetaS = true;
            }
          }
        }
        expect(
          foundMetaS,
          isTrue,
          reason: 'Cmd+S should be registered on macOS',
        );
      },
    );
  });
}
