import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/admin_repository.dart';
import '../models/admin_models.dart';

class BackupState {
  const BackupState({
    required this.backups,
    required this.schedules,
    this.sectionError,
    this.isExporting = false,
    this.isImporting = false,
    this.isSubmitting = false,
    this.jobId,
    this.jobProgress = 0.0,
    this.deletingId,
  });

  const BackupState.initial()
      : backups = const AsyncLoading(),
        schedules = const AsyncLoading(),
        sectionError = null,
        isExporting = false,
        isImporting = false,
        isSubmitting = false,
        jobId = null,
        jobProgress = 0.0,
        deletingId = null;

  final AsyncValue<List<BackupFile>> backups;
  final AsyncValue<List<BackupSchedule>> schedules;
  final String? sectionError;
  final bool isExporting;
  final bool isImporting;
  final bool isSubmitting;
  final String? jobId;
  final double jobProgress;
  final String? deletingId;

  BackupState copyWith({
    AsyncValue<List<BackupFile>>? backups,
    AsyncValue<List<BackupSchedule>>? schedules,
    String? sectionError,
    bool clearSectionError = false,
    bool? isExporting,
    bool? isImporting,
    bool? isSubmitting,
    String? jobId,
    bool clearJobId = false,
    double? jobProgress,
    String? deletingId,
    bool clearDeletingId = false,
  }) {
    return BackupState(
      backups: backups ?? this.backups,
      schedules: schedules ?? this.schedules,
      sectionError:
          clearSectionError ? null : (sectionError ?? this.sectionError),
      isExporting: isExporting ?? this.isExporting,
      isImporting: isImporting ?? this.isImporting,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      jobId: clearJobId ? null : (jobId ?? this.jobId),
      jobProgress: jobProgress ?? this.jobProgress,
      deletingId: clearDeletingId ? null : (deletingId ?? this.deletingId),
    );
  }
}

final backupControllerProvider =
    StateNotifierProvider<BackupController, BackupState>(
      (ref) => BackupController(
        repository: ref.read(adminRepositoryProvider),
      )..load(),
    );

class BackupController extends StateNotifier<BackupState> {
  BackupController({required AdminRepository repository})
      : _repository = repository,
        super(const BackupState.initial());

  final AdminRepository _repository;
  Timer? _pollTimer;

  // ---------------------------------------------------------------------------
  // Load
  // ---------------------------------------------------------------------------

  Future<void> loadBackups() async {
    state = state.copyWith(backups: const AsyncLoading());
    try {
      final data = await _repository.fetchBackups();
      state = state.copyWith(backups: AsyncData(data));
    } catch (error, stack) {
      printError(error, stack, '[BackupController] loadBackups failed');
      state = state.copyWith(backups: AsyncError(error, stack));
    }
  }

  Future<void> loadSchedules() async {
    state = state.copyWith(schedules: const AsyncLoading());
    try {
      final data = await _repository.fetchSchedules();
      state = state.copyWith(schedules: AsyncData(data));
    } catch (error, stack) {
      printError(error, stack, '[BackupController] loadSchedules failed');
      state = state.copyWith(schedules: AsyncError(error, stack));
    }
  }

  Future<void> load() async {
    await Future.wait([loadBackups(), loadSchedules()]);
  }

  // ---------------------------------------------------------------------------
  // Export with Timer polling
  // ---------------------------------------------------------------------------

  Future<void> startExport(List<String> modules) async {
    state = state.copyWith(isExporting: true, clearSectionError: true);
    try {
      final job = await _repository.startExport(modules);
      state = state.copyWith(jobId: job.id);
      _pollTimer =
          Timer.periodic(const Duration(seconds: 3), (_) => _pollJob(job.id));
    } catch (e) {
      printError(e, null, '[BackupController] startExport failed');
      state = state.copyWith(isExporting: false, sectionError: e.toString());
    }
  }

  Future<void> _pollJob(String jobId) async {
    try {
      final job = await _repository.fetchBackupJob(jobId);
      state = state.copyWith(jobProgress: job.progress);
      if (job.status == 'completed' || job.status == 'failed') {
        _pollTimer?.cancel();
        _pollTimer = null;
        state = state.copyWith(isExporting: false, clearJobId: true);
        if (job.status == 'completed') await loadBackups();
      }
    } catch (e) {
      printLog('[BackupController] _pollJob: $e');
    }
  }

  // ---------------------------------------------------------------------------
  // Import
  // ---------------------------------------------------------------------------

  Future<void> importBackup(String filePath, String strategy) async {
    state = state.copyWith(isImporting: true, clearSectionError: true);
    try {
      await _repository.importBackup(filePath, strategy);
      await loadBackups();
    } catch (e) {
      printError(e, null, '[BackupController] importBackup failed');
      state = state.copyWith(isImporting: false, sectionError: e.toString());
      return;
    }
    state = state.copyWith(isImporting: false);
  }

  // ---------------------------------------------------------------------------
  // Delete backup
  // ---------------------------------------------------------------------------

  Future<void> deleteBackup(String id) async {
    if (state.deletingId == id) return;
    state = state.copyWith(deletingId: id, clearSectionError: true);
    try {
      await _repository.deleteBackup(id);
      await loadBackups();
    } catch (e) {
      printError(e, null, '[BackupController] deleteBackup failed');
      state = state.copyWith(
        clearDeletingId: true,
        sectionError: e.toString(),
      );
      return;
    }
    state = state.copyWith(clearDeletingId: true);
  }

  // ---------------------------------------------------------------------------
  // Schedule CRUD
  // ---------------------------------------------------------------------------

  Future<void> createSchedule(BackupScheduleInput input) async {
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      await _repository.createSchedule(input);
      await loadSchedules();
    } catch (e) {
      printError(e, null, '[BackupController] createSchedule failed');
      state = state.copyWith(
        isSubmitting: false,
        sectionError: e.toString(),
      );
      return;
    }
    state = state.copyWith(isSubmitting: false);
  }

  Future<void> updateSchedule(String id, BackupScheduleInput input) async {
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      await _repository.updateSchedule(id, input);
      await loadSchedules();
    } catch (e) {
      printError(e, null, '[BackupController] updateSchedule failed');
      state = state.copyWith(
        isSubmitting: false,
        sectionError: e.toString(),
      );
      return;
    }
    state = state.copyWith(isSubmitting: false);
  }

  Future<void> deleteSchedule(String id) async {
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      await _repository.deleteSchedule(id);
      await loadSchedules();
    } catch (e) {
      printError(e, null, '[BackupController] deleteSchedule failed');
      state = state.copyWith(
        isSubmitting: false,
        sectionError: e.toString(),
      );
      return;
    }
    state = state.copyWith(isSubmitting: false);
  }

  // ---------------------------------------------------------------------------
  // Lifecycle
  // ---------------------------------------------------------------------------

  @override
  void dispose() {
    _pollTimer?.cancel(); // CRITICAL — prevents setState-after-dispose
    super.dispose();
  }
}
