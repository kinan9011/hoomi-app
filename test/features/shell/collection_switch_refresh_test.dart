import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:logger/logger.dart';
import 'package:mocktail/mocktail.dart';

class _MockLocationsRepository extends Mock implements LocationsRepository {}

class _MockTagsRepository extends Mock implements TagsRepository {}

void main() {
  // The shell keeps tab controllers alive, so before this the Locations tab
  // kept showing the previous collection after a switch.
  test('switching collection rebuilds kept-alive tab controllers', () {
    final level = Logger.level;
    Logger.level = Level.off; // unstubbed fetches fail and get logged
    addTearDown(() => Logger.level = level);
    final container = ProviderContainer(
      overrides: [
        locationsRepositoryProvider.overrideWithValue(
          _MockLocationsRepository(),
        ),
        tagsRepositoryProvider.overrideWithValue(_MockTagsRepository()),
      ],
    );
    addTearDown(container.dispose);
    container.listen(taxonomyControllerProvider, (_, _) {});
    final ids = container.read(activeGroupIdProvider.notifier);

    ids.state = 'a';
    final first = container.read(taxonomyControllerProvider.notifier);

    // Re-setting the same id (startup restore → fetched group) is no switch.
    ids.state = String.fromCharCodes('a'.codeUnits);
    expect(container.read(taxonomyControllerProvider.notifier), same(first));

    ids.state = 'b';
    expect(
      container.read(taxonomyControllerProvider.notifier),
      isNot(same(first)),
    );
  });

  test(
    'storage info accepts the null limit sent for unlimited collections',
    () {
      final info = GroupStorageInfo.fromJson({
        'usedBytes': 1048576,
        'limitBytes': null,
        'percentUsed': 0,
      });
      expect(info.limitBytes, 0);
      expect(info.usedBytes, 1048576);
    },
  );
}
