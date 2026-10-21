import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/features/onboarding/data/onboarding_draft_store.dart';
import 'package:hoomi_app/features/preferences/models/user_preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const draft = UserPreferences(
    locale: 'ar',
    currency: 'AED',
    enabledModules: ['utilities', 'expenses'],
  );

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('read returns null when no draft persisted', () async {
    const store = OnboardingDraftStore();
    expect(await store.read(), isNull);
  });

  test('save then read round-trips the preferences', () async {
    const store = OnboardingDraftStore();
    await store.save(draft);
    final loaded = await store.read();
    expect(loaded, isNotNull);
    expect(loaded!.locale, 'ar');
    expect(loaded.currency, 'AED');
    expect(loaded.enabledModules, ['utilities', 'expenses']);
  });

  test('save records the picked fields; readPicked reads them back', () async {
    const store = OnboardingDraftStore();
    await store.save(draft, picked: {kDraftPickedCurrency});
    expect(await store.readPicked(), {kDraftPickedCurrency});
    // The prefs still round-trip (the extra key is ignored by fromJson).
    expect((await store.read())!.currency, 'AED');
    await store.save(draft);
    expect(await store.readPicked(), isEmpty);
  });

  test(
    'readPicked is null with no draft or a draft from before picks',
    () async {
      const store = OnboardingDraftStore();
      expect(await store.readPicked(), isNull);
      SharedPreferences.setMockInitialValues({
        Env.keyOnboardingDraft:
            '{"locale":"ar","currency":"AED","enabled_modules":[]}',
      });
      expect(await store.readPicked(), isNull);
      expect((await store.read())!.locale, 'ar');
    },
  );

  test(
    'save also mirrors non-core enabled modules to the local module store',
    () async {
      const store = OnboardingDraftStore();
      await store.save(draft);
      final sp = await SharedPreferences.getInstance();
      // ponytail: sorted at write time for stable disk representation.
      expect(sp.getStringList(Env.keyEnabledModules), [
        'expenses',
        'utilities',
      ]);
    },
  );

  test('save omits core modules from the local module store mirror', () async {
    const store = OnboardingDraftStore();
    await store.save(
      const UserPreferences(
        locale: 'en',
        currency: 'EUR',
        enabledModules: ['inventory', 'locations', 'utilities'],
      ),
    );
    final sp = await SharedPreferences.getInstance();
    // ponytail: core modules are implicit and never written; only opted-in
    // optional modules land in the device-local module store.
    expect(sp.getStringList(Env.keyEnabledModules), ['utilities']);
  });

  test('clear removes the persisted draft', () async {
    const store = OnboardingDraftStore();
    await store.save(draft);
    await store.clear();
    expect(await store.read(), isNull);
  });
}
