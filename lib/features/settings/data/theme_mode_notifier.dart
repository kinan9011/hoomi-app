// Theme mode notifier — re-exports from appearance_notifier.dart.
//
// AppearanceNotifier in appearance_notifier.dart is now the single source of
// truth for all appearance preferences including theme mode.
//
// This file re-exports the symbols previously declared here so that existing
// imports continue to compile without changes.
export '../../../core/theme/appearance_notifier.dart'
    show themeModeNotifierProvider, appPreferencesStoreProvider;
