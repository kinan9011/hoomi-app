import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../data/admin_repository.dart';
import '../models/admin_models.dart';

/// Import strategies accepted by POST /api/v1/backups/import.
abstract final class BackupStrategy {
  static const merge = 'merge';

  /// Wipes the group's data before restoring. Destructive.
  static const cleanRestore = 'clean_restore';
}

/// The picked file is not a readable Hoomi backup (POST /backups/validate
/// rejected it).
class InvalidBackupArchiveException implements Exception {
  const InvalidBackupArchiveException();
}

class BackupState {
  const BackupState({
    required this.backups,
    required this.schedules,
    this.sectionError,
    this.isStarting = false,
    this.activeJob,
    this.finishedJob,
    this.isSubmitting = false,
    this.deletingId,
    this.downloadingId,
  });

  const BackupState.initial()
    : backups = const AsyncLoading(),
      schedules = const AsyncLoading(),
      sectionError = null,
      isStarting = false,
      activeJob = null,
      finishedJob = null,
      isSubmitting = false,
      deletingId = null,
      downloadingId = null;

  final AsyncValue<List<BackupFile>> backups;
  final AsyncValue<List<BackupSchedule>> schedules;

  /// The last failed action's error; shown as localized text only.
  final Object? sectionError;

  /// An export/import request is being sent (before a job id exists).
  final bool isStarting;

  /// The export/import job being polled.
  final BackupJob? activeJob;

  /// The job that just reached a terminal status; the screen reports it once
  /// and calls [BackupController.acknowledgeFinishedJob].
  final BackupJob? finishedJob;
  final bool isSubmitting;
  final String? deletingId;
  final String? downloadingId;

  bool get isJobRunning => isStarting || activeJob != null;
  bool get isExporting => isJobRunning && (activeJob?.type ?? '') != 'import';
  double get jobProgress => activeJob?.fraction ?? 0;

  BackupState copyWith({
    AsyncValue<List<BackupFile>>? backups,
    AsyncValue<List<BackupSchedule>>? schedules,
    Object? sectionError,
    bool clearSectionError = false,
    bool? isStarting,
    BackupJob? activeJob,
    bool clearActiveJob = false,
    BackupJob? finishedJob,
    bool clearFinishedJob = false,
    bool? isSubmitting,
    String? deletingId,
    bool clearDeletingId = false,
    String? downloadingId,
    bool clearDownloadingId = false,
  }) {
    return BackupState(
      backups: backups ?? this.backups,
      schedules: schedules ?? this.schedules,
      sectionError: clearSectionError
          ? null
          : (sectionError ?? this.sectionError),
      isStarting: isStarting ?? this.isStarting,
      activeJob: clearActiveJob ? null : (activeJob ?? this.activeJob),
      finishedJob: clearFinishedJob ? null : (finishedJob ?? this.finishedJob),
      isSubmitting: isSubmitting ?? this.isSubmitting,
      deletingId: clearDeletingId ? null : (deletingId ?? this.deletingId),
      downloadingId: clearDownloadingId
          ? null
          : (downloadingId ?? this.downloadingId),
    );
  }
}

final backupControllerProvider =
    StateNotifierProvider<BackupController, BackupState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return BackupController(
        repository: ref.read(adminRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class BackupController extends StateNotifier<BackupState> {
  BackupController({
    required AdminRepository repository,
    required CancelToken cancelToken,
    this.pollInterval = const Duration(seconds: 2),
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const BackupState.initial());

  final AdminRepository _repository;
  final CancelToken _cancelToken;
  final Duration pollInterval;
  Timer? _pollTimer;
  bool _polling = false;
  int _pollErrors = 0;

  static const _maxPollErrors = 5;

  // ---------------------------------------------------------------------------
  // Load
  // ---------------------------------------------------------------------------

  Future<void> loadBackups() async {
    if (!state.backups.hasValue) {
      state = state.copyWith(backups: const AsyncLoading());
    }
    try {
      final data = await _repository.fetchBackups(cancelToken: _cancelToken);
      if (mounted) state = state.copyWith(backups: AsyncData(data));
    } on DioException catch (e, stack) {
      if (e.type == DioExceptionType.cancel) return;
      _onListError(e, stack, schedules: false);
    } catch (error, stack) {
      _onListError(error, stack, schedules: false);
    }
  }

  Future<void> loadSchedules() async {
    if (!state.schedules.hasValue) {
      state = state.copyWith(schedules: const AsyncLoading());
    }
    try {
      final data = await _repository.fetchSchedules(cancelToken: _cancelToken);
      if (mounted) state = state.copyWith(schedules: AsyncData(data));
    } on DioException catch (e, stack) {
      if (e.type == DioExceptionType.cancel) return;
      _onListError(e, stack, schedules: true);
    } catch (error, stack) {
      _onListError(error, stack, schedules: true);
    }
  }

  void _onListError(Object error, StackTrace stack, {required bool schedules}) {
    printError(error, stack, '[BackupController] load failed');
    if (!mounted) return;
    final current = schedules ? state.schedules : state.backups;
    if (current.hasValue) {
      state = state.copyWith(sectionError: error);
    } else if (schedules) {
      state = state.copyWith(schedules: AsyncError(error, stack));
    } else {
      state = state.copyWith(backups: AsyncError(error, stack));
    }
  }

  Future<void> load() async {
    await Future.wait([loadBackups(), loadSchedules(), _resumeRunningJob()]);
  }

  /// Picks up a job that is still running (e.g. started before the app was
  /// restarted) so the screen shows its progress instead of a 409.
  Future<void> _resumeRunningJob() async {
    if (state.activeJob != null) return;
    try {
      final jobs = await _repository.fetchBackupJobs(cancelToken: _cancelToken);
      final running = jobs.where((j) => j.isRunning).firstOrNull;
      if (running != null && mounted && state.activeJob == null) {
        _track(running);
      }
    } catch (error, stack) {
      printError(error, stack, '[BackupController] job lookup failed');
    }
  }

  // ---------------------------------------------------------------------------
  // Export / import jobs
  // ---------------------------------------------------------------------------

  /// Starts a full export. Returns true when a job was started.
  Future<bool> startExport({bool includeAttachments = true}) async {
    if (state.isJobRunning) return false;
    state = state.copyWith(isStarting: true, clearSectionError: true);
    try {
      final jobId = await _repository.startExport(
        const [],
        includeAttachments: includeAttachments,
        cancelToken: _cancelToken,
      );
      if (!mounted) return false;
      state = state.copyWith(isStarting: false);
      _track(BackupJob(id: jobId, type: 'export'));
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      return _onStartError(e, 'startExport');
    } catch (error) {
      return _onStartError(error, 'startExport');
    }
  }

  /// Validates the archive, then starts a restore with [strategy]
  /// ([BackupStrategy]). Pass [bytes] on web. Returns true when a job was
  /// started.
  Future<bool> importBackup({
    String? filePath,
    Uint8List? bytes,
    required String filename,
    required String strategy,
  }) async {
    if (state.isJobRunning) return false;
    state = state.copyWith(isStarting: true, clearSectionError: true);
    try {
      try {
        await _repository.validateBackup(
          filePath: filePath,
          bytes: bytes,
          filename: filename,
          cancelToken: _cancelToken,
        );
      } on ValidationException {
        throw const InvalidBackupArchiveException();
      }
      final jobId = await _repository.importBackup(
        filePath: filePath,
        bytes: bytes,
        filename: filename,
        strategy: strategy,
        cancelToken: _cancelToken,
      );
      if (!mounted) return false;
      state = state.copyWith(isStarting: false);
      _track(BackupJob(id: jobId, type: 'import'));
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      return _onStartError(e, 'importBackup');
    } catch (error) {
      return _onStartError(error, 'importBackup');
    }
  }

  bool _onStartError(Object error, String action) {
    printError(error, null, '[BackupController] $action failed');
    if (mounted) state = state.copyWith(isStarting: false, sectionError: error);
    return false;
  }

  void _track(BackupJob job) {
    _pollTimer?.cancel();
    _pollErrors = 0;
    state = state.copyWith(activeJob: job, clearFinishedJob: true);
    _pollTimer = Timer.periodic(pollInterval, (_) => _poll(job.id, job.type));
  }

  Future<void> _poll(String jobId, String type) async {
    if (_polling) return;
    _polling = true;
    try {
      final fetched = await _repository.fetchBackupJob(
        jobId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      _pollErrors = 0;
      final job = fetched.copyWith(id: jobId, type: type);
      if (job.isRunning) {
        state = state.copyWith(activeJob: job);
        return;
      }
      _stopPolling();
      state = state.copyWith(clearActiveJob: true, finishedJob: job);
      if (type == 'export') await loadBackups();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      _onPollError(e, jobId, type);
    } catch (error) {
      _onPollError(error, jobId, type);
    } finally {
      _polling = false;
    }
  }

  void _onPollError(Object error, String jobId, String type) {
    printLog('[BackupController] poll failed: $error');
    if (!mounted || ++_pollErrors < _maxPollErrors) return;
    _stopPolling();
    state = state.copyWith(
      clearActiveJob: true,
      finishedJob: BackupJob(id: jobId, type: type, status: 'unknown'),
    );
  }

  void _stopPolling() {
    _pollTimer?.cancel();
    _pollTimer = null;
  }

  /// Cancels the running job. The next poll reports its final status.
  Future<bool> cancelActiveJob() async {
    final job = state.activeJob;
    if (job == null) return false;
    try {
      await _repository.cancelBackupJob(job.id, cancelToken: _cancelToken);
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      return _onActionError(e, 'cancelJob');
    } catch (error) {
      return _onActionError(error, 'cancelJob');
    }
  }

  void acknowledgeFinishedJob() {
    state = state.copyWith(clearFinishedJob: true);
  }

  // ---------------------------------------------------------------------------
  // Files
  // ---------------------------------------------------------------------------

  /// Downloads [file] and returns it ready to share/save, or null on failure.
  Future<XFile?> download(BackupFile file) async {
    if (state.downloadingId != null) return null;
    state = state.copyWith(downloadingId: file.id, clearSectionError: true);
    try {
      final XFile result;
      if (kIsWeb) {
        final bytes = await _repository.downloadBackupBytes(
          file.id,
          cancelToken: _cancelToken,
        );
        result = XFile.fromData(
          Uint8List.fromList(bytes),
          name: file.filename,
          mimeType: 'application/zip',
        );
      } else {
        final dir = await getTemporaryDirectory();
        final path = '${dir.path}/${file.filename}';
        await _repository.downloadBackup(
          file.id,
          path,
          cancelToken: _cancelToken,
        );
        result = XFile(path, name: file.filename, mimeType: 'application/zip');
      }
      if (mounted) state = state.copyWith(clearDownloadingId: true);
      return result;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return null;
      _onDownloadError(e);
      return null;
    } catch (error) {
      _onDownloadError(error);
      return null;
    }
  }

  void _onDownloadError(Object error) {
    printError(error, null, '[BackupController] download failed');
    if (mounted) {
      state = state.copyWith(clearDownloadingId: true, sectionError: error);
    }
  }

  Future<bool> deleteBackup(String id) async {
    if (state.deletingId != null) return false;
    state = state.copyWith(deletingId: id, clearSectionError: true);
    try {
      await _repository.deleteBackup(id, cancelToken: _cancelToken);
      if (!mounted) return false;
      final current = state.backups.value ?? const <BackupFile>[];
      state = state.copyWith(
        clearDeletingId: true,
        backups: AsyncData([
          for (final f in current)
            if (f.id != id) f,
        ]),
      );
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      return _onActionError(e, 'deleteBackup');
    } catch (error) {
      return _onActionError(error, 'deleteBackup');
    }
  }

  bool _onActionError(Object error, String action) {
    printError(error, null, '[BackupController] $action failed');
    if (mounted) {
      state = state.copyWith(
        clearDeletingId: true,
        isSubmitting: false,
        sectionError: error,
      );
    }
    return false;
  }

  // ---------------------------------------------------------------------------
  // Schedules
  // ---------------------------------------------------------------------------

  Future<bool> createSchedule(BackupScheduleInput input) =>
      _mutateSchedule('createSchedule', () async {
        final created = await _repository.createSchedule(
          input,
          cancelToken: _cancelToken,
        );
        final current = state.schedules.value ?? const <BackupSchedule>[];
        return [...current, created];
      });

  Future<bool> updateSchedule(String id, BackupScheduleInput input) =>
      _mutateSchedule('updateSchedule', () async {
        final updated = await _repository.updateSchedule(
          id,
          input,
          cancelToken: _cancelToken,
        );
        final current = state.schedules.value ?? const <BackupSchedule>[];
        return [for (final s in current) s.id == id ? updated : s];
      });

  /// Turns a schedule on or off, keeping every other field (including the
  /// masked destinations, which the backend merges with the stored ones).
  Future<bool> setScheduleEnabled(BackupSchedule s, bool enabled) =>
      updateSchedule(s.id, scheduleInputFrom(s).copyWith(enabled: enabled));

  Future<bool> deleteSchedule(String id) =>
      _mutateSchedule('deleteSchedule', () async {
        await _repository.deleteSchedule(id, cancelToken: _cancelToken);
        final current = state.schedules.value ?? const <BackupSchedule>[];
        return [
          for (final s in current)
            if (s.id != id) s,
        ];
      });

  Future<bool> _mutateSchedule(
    String action,
    Future<List<BackupSchedule>> Function() run,
  ) async {
    if (state.isSubmitting) return false;
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      final next = await run();
      if (!mounted) return false;
      state = state.copyWith(isSubmitting: false, schedules: AsyncData(next));
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      return _onActionError(e, action);
    } catch (error) {
      return _onActionError(error, action);
    }
  }

  void clearError() => state = state.copyWith(clearSectionError: true);

  @override
  void dispose() {
    _stopPolling();
    super.dispose();
  }
}

/// A full PUT body for [s]: the backend replaces every field.
BackupScheduleInput scheduleInputFrom(BackupSchedule s) => BackupScheduleInput(
  name: s.name,
  enabled: s.enabled,
  frequency: s.frequency,
  timeOfDay: s.timeOfDay,
  dayOfWeek: s.dayOfWeek,
  dayOfMonth: s.dayOfMonth,
  modules: s.modules,
  includeAttachments: s.includeAttachments,
  retentionCount: s.retentionCount,
  destinations: s.destinations,
);
