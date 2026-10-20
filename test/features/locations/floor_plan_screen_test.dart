import 'dart:convert';
import 'dart:math' as math;

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/locations/data/floor_plan_controller.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/locations/ui/floor_plan_screen.dart';
import 'package:image_picker/image_picker.dart';

import '../../helpers/screen_matrix.dart';

// 1x1 transparent PNG.
final _png = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg==',
);

class _FakeRepo extends LocationsRepository {
  _FakeRepo({this.plan, this.loadError, this.uploadError}) : super(Dio());

  FloorPlan? plan;
  Object? loadError;
  Object? uploadError;
  int loadCalls = 0;
  final List<List<FloorPlanMarker>> markerPuts = [];
  final List<String?> uploadedNames = [];
  bool deleted = false;

  @override
  Future<FloorPlan?> fetchFloorPlan(
    String locationId, {
    CancelToken? cancelToken,
  }) async {
    loadCalls++;
    if (loadError != null) throw loadError!;
    return plan;
  }

  @override
  Future<FloorPlan> uploadFloorPlan(
    String locationId,
    String filePath, {
    String? filename,
    CancelToken? cancelToken,
  }) async {
    uploadedNames.add(filename);
    if (uploadError != null) throw uploadError!;
    return plan = const FloorPlan(id: 'fp-new', markers: []);
  }

  @override
  Future<FloorPlan?> updateFloorPlanMarkers(
    String locationId,
    List<FloorPlanMarker> markers, {
    CancelToken? cancelToken,
  }) async {
    markerPuts.add(markers);
    return null;
  }

  @override
  Future<void> deleteFloorPlan(
    String locationId, {
    CancelToken? cancelToken,
  }) async {
    deleted = true;
  }
}

class _FakeItems extends ItemsRepository {
  _FakeItems() : super(Dio());

  @override
  Future<ItemsPage> fetchItems(
    ItemsQuery query, {
    CancelToken? cancelToken,
  }) async => ItemsPage(
    total: 1,
    items: [
      ItemSummary(
        id: 'item-9',
        assetId: 'A-9',
        name: 'Toolbox',
        quantity: 1,
        createdAt: DateTime.utc(2026),
        updatedAt: DateTime.utc(2026),
      ),
    ],
  );
}

const _plan = FloorPlan(
  id: 'fp-1',
  markers: [
    FloorPlanMarker(
      id: 'm-1',
      x: 0.25,
      y: 0.5,
      itemId: 'item-1',
      itemName: 'Drill',
    ),
  ],
);

List<Override> _overrides(
  _FakeRepo repo, {
  FloorPlanPermissions perms = const FloorPlanPermissions.all(),
  XFile? pick,
}) => [
  floorPlanControllerProvider.overrideWith(
    (ref, id) => FloorPlanController(
      repository: repo,
      locationId: id,
      cancelToken: CancelToken(),
    )..load(),
  ),
  floorPlanPermissionsProvider.overrideWithValue(perms),
  floorPlanImageProvider.overrideWith(
    (ref, key) async => FloorPlanImage(bytes: _png, size: const Size(800, 600)),
  ),
  itemsRepositoryProvider.overrideWithValue(_FakeItems()),
  floorPlanImagePickerProvider.overrideWithValue((_) async => pick),
];

Widget _screen() =>
    const FloorPlanScreen(locationId: 'loc-1', locationName: 'Garage');

void _expectNoLetterStacking(WidgetTester tester, String reason) {
  for (final p in tester.allRenderObjects.whereType<RenderParagraph>()) {
    if (!p.hasSize || p.size.isEmpty) continue;
    final text = p.text.toPlainText().trim();
    if (text.runes.length < 6) continue;
    final natural = p.getMaxIntrinsicWidth(double.infinity);
    expect(
      p.size.width >= math.min(natural - 1, 48),
      isTrue,
      reason: '"$text" squeezed to ${p.size.width}px ($reason)',
    );
  }
}

void main() {
  testWidgets('empty state offers upload only with permission', (tester) async {
    await pumpScreenAt(
      tester,
      screenBuilder: _screen,
      overrides: _overrides(_FakeRepo()),
    );
    expect(find.text('No floor plan yet'), findsOneWidget);
    expect(find.text('Upload Floor Plan'), findsOneWidget);

    await pumpScreenAt(
      tester,
      screenBuilder: _screen,
      overrides: _overrides(
        _FakeRepo(),
        perms: const FloorPlanPermissions(
          canUpload: false,
          canEditMarkers: false,
          canDelete: false,
        ),
      ),
    );
    expect(find.text('Upload Floor Plan'), findsNothing);
    expect(find.textContaining('collection admin'), findsOneWidget);
  });

  testWidgets('load failure shows retry that reloads', (tester) async {
    final repo = _FakeRepo(
      loadError: const NetworkException(message: 'offline'),
    );
    await pumpScreenAt(
      tester,
      screenBuilder: _screen,
      overrides: _overrides(repo),
    );
    expect(find.textContaining('could not load the floor plan'), findsOne);
    repo.loadError = null;
    repo.plan = _plan;
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(repo.loadCalls, 2);
    expect(find.bySemanticsLabel('Marker: Drill'), findsOneWidget);
  });

  testWidgets('unsupported image type is rejected before upload', (
    tester,
  ) async {
    final repo = _FakeRepo();
    await pumpScreenAt(
      tester,
      screenBuilder: _screen,
      overrides: _overrides(
        repo,
        pick: XFile.fromData(_png, name: 'scan.bmp', path: '/tmp/scan.bmp'),
      ),
    );
    await tester.tap(find.text('Upload Floor Plan'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Choose from gallery'));
    await tester.pumpAndSettle();
    expect(
      find.text('Use a JPG, PNG, GIF, WebP or HEIC image.'),
      findsOneWidget,
    );
    expect(repo.uploadedNames, isEmpty);
  });

  testWidgets('upload sends the picked file name and shows the plan', (
    tester,
  ) async {
    final repo = _FakeRepo();
    await pumpScreenAt(
      tester,
      screenBuilder: _screen,
      overrides: _overrides(
        repo,
        pick: XFile.fromData(_png, name: 'plan.png', path: '/tmp/plan.png'),
      ),
    );
    await tester.tap(find.text('Upload Floor Plan'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Choose from gallery'));
    await tester.pumpAndSettle();
    expect(repo.uploadedNames, ['plan.png']);
    expect(find.text('Floor plan saved'), findsOneWidget);
    expect(find.text('Add Marker'), findsOneWidget);
  });

  testWidgets('server validation error maps to the file-type message', (
    tester,
  ) async {
    final repo = _FakeRepo(
      uploadError: const ValidationException(message: 'unsupported file type'),
    );
    await pumpScreenAt(
      tester,
      screenBuilder: _screen,
      overrides: _overrides(
        repo,
        pick: XFile.fromData(_png, name: 'plan.png', path: '/tmp/plan.png'),
      ),
    );
    await tester.tap(find.text('Upload Floor Plan'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Choose from gallery'));
    await tester.pumpAndSettle();
    expect(
      find.text('Use a JPG, PNG, GIF, WebP or HEIC image.'),
      findsOneWidget,
    );
  });

  testWidgets('tapping a marker offers open and remove; remove saves', (
    tester,
  ) async {
    final repo = _FakeRepo(plan: _plan);
    await pumpScreenAt(
      tester,
      screenBuilder: _screen,
      overrides: _overrides(repo),
    );
    await tester.tap(find.bySemanticsLabel('Marker: Drill'));
    await tester.pumpAndSettle();
    expect(find.text('Open item'), findsOneWidget);
    await tester.tap(find.text('Remove marker'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Remove'));
    await tester.pumpAndSettle();
    expect(repo.markerPuts.single, isEmpty);
    expect(find.bySemanticsLabel('Marker: Drill'), findsNothing);
  });

  testWidgets('read-only users cannot remove markers or place new ones', (
    tester,
  ) async {
    await pumpScreenAt(
      tester,
      screenBuilder: _screen,
      overrides: _overrides(
        _FakeRepo(plan: _plan),
        perms: const FloorPlanPermissions(
          canUpload: false,
          canEditMarkers: false,
          canDelete: false,
        ),
      ),
    );
    expect(find.text('Add Marker'), findsNothing);
    // Replace / delete live in the overflow menu, hidden without rights.
    expect(find.byTooltip('More options'), findsNothing);
    await tester.tap(find.bySemanticsLabel('Marker: Drill'));
    await tester.pumpAndSettle();
    expect(find.text('Open item'), findsOneWidget);
    expect(find.text('Remove marker'), findsNothing);
  });

  testWidgets('placing a marker uses the tapped spot on the image', (
    tester,
  ) async {
    final repo = _FakeRepo(
      plan: const FloorPlan(id: 'fp-1', markers: []),
    );
    await pumpScreenAt(
      tester,
      screenBuilder: _screen,
      overrides: _overrides(repo),
    );
    await tester.tap(find.text('Add Marker'));
    await tester.pumpAndSettle();
    expect(find.text('Cancel placement'), findsOneWidget);

    // Tap the centre of the drawn plan image.
    final image = find.byType(Image);
    await tester.tapAt(tester.getCenter(image));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Toolbox'));
    await tester.pumpAndSettle();

    final marker = repo.markerPuts.single.single;
    expect(marker.itemId, 'item-9');
    expect(marker.itemName, 'Toolbox');
    expect(marker.x, closeTo(0.5, 0.01));
    expect(marker.y, closeTo(0.5, 0.01));
  });

  testWidgets('delete keeps the user on the screen with the empty state', (
    tester,
  ) async {
    final repo = _FakeRepo(plan: _plan);
    await pumpScreenAt(
      tester,
      screenBuilder: _screen,
      overrides: _overrides(repo),
    );
    await tester.tap(find.byTooltip('More options'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete Floor Plan'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(repo.deleted, isTrue);
    expect(find.text('No floor plan yet'), findsOneWidget);
    expect(find.text('Floor plan deleted'), findsOneWidget);
  });

  testWidgets('HEIC is accepted (server converts it, L6)', (tester) async {
    final repo = _FakeRepo();
    await pumpScreenAt(
      tester,
      screenBuilder: _screen,
      overrides: _overrides(
        repo,
        pick: XFile.fromData(
          _png,
          name: 'IMG_0001.HEIC',
          path: '/tmp/IMG_0001.HEIC',
        ),
      ),
    );
    await tester.tap(find.text('Upload Floor Plan'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Choose from gallery'));
    await tester.pumpAndSettle();
    expect(repo.uploadedNames, ['IMG_0001.HEIC']);
  });

  testWidgets('replace says the markers are kept (L3)', (tester) async {
    await pumpScreenAt(
      tester,
      screenBuilder: _screen,
      overrides: _overrides(_FakeRepo(plan: _plan)),
    );
    await tester.tap(find.byTooltip('More options'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Replace image'));
    await tester.pumpAndSettle();
    expect(
      find.text(
        'The current image will be replaced. Its marker stays where it is, '
        'so move it if the new image is laid out differently.',
      ),
      findsOneWidget,
    );
  });

  for (final locale in const [
    MatrixLocale(Locale('de'), 2),
    MatrixLocale(Locale('ar'), 2),
  ]) {
    testWidgets('320x640 layout in $locale (empty + loaded)', (tester) async {
      for (final repo in [_FakeRepo(), _FakeRepo(plan: _plan)]) {
        await pumpScreenAt(
          tester,
          screenBuilder: _screen,
          overrides: _overrides(repo),
          width: 320,
          height: 640,
          locale: locale,
        );
        expect(tester.takeException(), isNull);
        _expectNoLetterStacking(tester, '$locale');
      }
    });
  }

  testWidgets('tablet and desktop widths render without exceptions', (
    tester,
  ) async {
    for (final width in const [800.0, 1280.0]) {
      await pumpScreenAt(
        tester,
        screenBuilder: _screen,
        overrides: _overrides(_FakeRepo(plan: _plan)),
        width: width,
      );
      expect(tester.takeException(), isNull);
      expect(find.bySemanticsLabel('Marker: Drill'), findsOneWidget);
    }
  });
}
