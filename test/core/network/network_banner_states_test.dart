import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/network/network_banner.dart';
import 'package:hoomi_app/core/offline/sync_engine.dart';

void main() {
  BannerSnapshot snapshot({
    bool online = true,
    SyncEngineState syncState = SyncEngineState.idle,
    int pendingChanges = 0,
    int pendingAttachments = 0,
    int failedAttachments = 0,
    bool attachmentsActive = false,
    Object? lastError,
  }) {
    return BannerSnapshot(
      isOnline: online,
      syncState: syncState,
      pendingChanges: pendingChanges,
      pendingAttachments: pendingAttachments,
      failedAttachments: failedAttachments,
      attachmentsActive: attachmentsActive,
      lastError: lastError,
    );
  }

  group('BannerSnapshot state derivation', () {
    test('shows offlineViewingCache when offline without pending work', () {
      expect(snapshot(online: false).state, isA<OfflineViewingCacheState>());
    });

    test('shows offlinePendingChanges for pending JSON or attachments', () {
      expect(
        snapshot(online: false, pendingChanges: 2).state,
        isA<OfflinePendingChangesState>(),
      );
      expect(
        snapshot(online: false, pendingAttachments: 1).state,
        isA<OfflinePendingChangesState>(),
      );
    });

    test('shows syncing only while sync or attachment work is active', () {
      expect(
        snapshot(syncState: SyncEngineState.flushing, pendingChanges: 2).state,
        isA<SyncingState>(),
      );
      expect(
        snapshot(
          online: true,
          pendingAttachments: 1,
          attachmentsActive: true,
        ).state,
        isA<SyncingState>(),
      );
    });

    test('shows syncError after an engine or attachment failure', () {
      expect(snapshot(failedAttachments: 1).state, isA<SyncErrorState>());
      expect(
        snapshot(syncState: SyncEngineState.error).state,
        isA<SyncErrorState>(),
      );
    });

    test('hides the banner when online and idle without an error', () {
      expect(snapshot().state, isNull);
    });

    test(
      'prioritizes error, active work, pending offline work, then cache',
      () {
        expect(
          snapshot(
            online: false,
            syncState: SyncEngineState.flushing,
            pendingChanges: 1,
            lastError: StateError('failed'),
          ).state,
          isA<SyncErrorState>(),
        );
        expect(
          snapshot(
            online: false,
            syncState: SyncEngineState.pulling,
            pendingChanges: 1,
          ).state,
          isA<SyncingState>(),
        );
      },
    );
  });

  test(
    'BannerRetryGuard coalesces duplicate retries into one flight',
    () async {
      final guard = BannerRetryGuard();
      var calls = 0;
      final completer = Future<void>.delayed(const Duration(milliseconds: 20));

      Future<void> retry() async {
        calls++;
        await completer;
      }

      await Future.wait([guard.run(retry), guard.run(retry)]);

      expect(calls, 1);
      expect(guard.isRunning, isFalse);
    },
  );

  test('state transitions from offline cache to syncing to hidden idle', () {
    var current = snapshot(online: false);
    expect(current.state, isA<OfflineViewingCacheState>());

    current = snapshot(syncState: SyncEngineState.flushing, pendingChanges: 1);
    expect(current.state, isA<SyncingState>());

    current = snapshot();
    expect(current.state, isNull);
  });
}
