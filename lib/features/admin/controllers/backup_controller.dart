import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/admin_repository.dart';
import '../models/admin_models.dart';

class BackupState {
  const BackupState({
    required this.files,
    required this.schedules,
    this.activeJob,
    this.isExporting = false,
    this.isImporting = false,
    this.sectionError,
  });

  const BackupState.initial()
      : files = const AsyncLoading(),
        schedules = const AsyncLoading(),
        activeJob = null,
        isExporting = false,
        isImporting = false,
        sectionError = null;

  final AsyncValue<List<BackupFile>> files;
  final AsyncValue<List<BackupSchedule>> schedules;
  final BackupJob? activeJob;
  final bool isExporting;
  final bool isImporting;
  final String? sectionError;

  BackupState copyWith({
    AsyncValue<List<BackupFile>>? files,
    AsyncValue<List<BackupSchedule>>? schedules,
    BackupJob? activeJob,
    bool clearActiveJob = false,
    bool? isExporting,
    bool? isImporting,
    String? sectionError,
    bool clearSectionError = false,
  }) {
    return BackupState(
      files: files ?? this.files,
      schedules: schedules ?? this.schedules,
      activeJob: clearActiveJob ? null : (activeJob ?? this.activeJob),
      isExporting: isExporting ?? this.isExporting,
      isImporting: isImporting ?? this.isImporting,
      sectionError: clearSectionError ? null : (sectionError ?? this.sectionError),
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

  Future<void> load() async {
    throw UnimplementedError();
  }

  Future<void> startExport(List<String> modules) async {
    throw UnimplementedError();
  }

  Future<void> importBackup(String filePath, String mode) async {
    throw UnimplementedError();
  }

  Future<void> deleteBackup(String id) async {
    throw UnimplementedError();
  }

  Future<void> createSchedule(BackupScheduleInput input) async {
    throw UnimplementedError();
  }

  Future<void> updateSchedule(String id, BackupScheduleInput input) async {
    throw UnimplementedError();
  }

  Future<void> deleteSchedule(String id) async {
    throw UnimplementedError();
  }

  @override
  void dispose() {
    _pollTimer?.cancel();
    super.dispose();
  }
}
