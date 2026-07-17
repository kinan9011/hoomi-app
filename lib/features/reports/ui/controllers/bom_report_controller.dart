import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/logging/logs.dart';
import '../../data/reports_repository.dart';

// Sentinel used so copyWith(error: null) actually clears the error field.
const Object _sentinel = Object();

class BomReportState {
  const BomReportState({this.isLoading = false, this.error});

  final bool isLoading;
  final Object? error;

  BomReportState copyWith({bool? isLoading, Object? error = _sentinel}) {
    return BomReportState(
      isLoading: isLoading ?? this.isLoading,
      error: identical(error, _sentinel) ? this.error : error,
    );
  }
}

final bomReportControllerProvider =
    StateNotifierProvider<BomReportController, BomReportState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return BomReportController(
        repository: ref.read(reportsRepositoryProvider),
        cancelToken: cancelToken,
      );
    });

class BomReportController extends StateNotifier<BomReportState> {
  BomReportController({
    required ReportsRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const BomReportState());

  final ReportsRepository _repository;
  final CancelToken _cancelToken;

  Future<void> download() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final bytes = await _repository.getBomCsv(cancelToken: _cancelToken);
      await _shareBytes(bytes, 'bill_of_materials.csv');
      state = state.copyWith(isLoading: false);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[BomReportController] download failed');
      state = state.copyWith(isLoading: false, error: e);
    } catch (error) {
      printError(error, null, '[BomReportController] download failed');
      state = state.copyWith(isLoading: false, error: error);
    }
  }

  Future<void> _shareBytes(Uint8List bytes, String filename) async {
    if (Platform.isLinux) {
      final dir =
          await getDownloadsDirectory() ?? await getTemporaryDirectory();
      final file = File('${dir.path}/$filename');
      await file.writeAsBytes(bytes);
      await launchUrl(Uri.file(file.path));
      return;
    }
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$filename');
    await file.writeAsBytes(bytes);
    await Share.shareXFiles([XFile(file.path)]);
  }
}
