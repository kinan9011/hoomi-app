import 'package:flutter_riverpod/flutter_riverpod.dart';

// TODO: move to settings_models.dart in Wave 1
class ApiKey {
  final String id;
  final String name;
  final DateTime createdAt;
  final DateTime? lastUsedAt;
  final String? value;

  const ApiKey({
    required this.id,
    required this.name,
    required this.createdAt,
    this.lastUsedAt,
    this.value,
  });

  factory ApiKey.fromJson(Map<String, dynamic> json) =>
      throw UnimplementedError();
}

class ApiKeysState {
  const ApiKeysState({
    required this.apiKeys,
    required this.isSubmitting,
    this.deletingId,
    this.sectionError,
  });

  const ApiKeysState.initial()
    : apiKeys = const AsyncLoading(),
      isSubmitting = false,
      deletingId = null,
      sectionError = null;

  final AsyncValue<List<ApiKey>> apiKeys;
  final bool isSubmitting;
  final String? deletingId;
  final String? sectionError;

  ApiKeysState copyWith({
    AsyncValue<List<ApiKey>>? apiKeys,
    bool? isSubmitting,
    String? deletingId,
    bool clearDeletingId = false,
    String? sectionError,
    bool clearSectionError = false,
  }) {
    return ApiKeysState(
      apiKeys: apiKeys ?? this.apiKeys,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      deletingId: clearDeletingId ? null : (deletingId ?? this.deletingId),
      sectionError:
          clearSectionError ? null : (sectionError ?? this.sectionError),
    );
  }
}

final apiKeysControllerProvider =
    StateNotifierProvider<ApiKeysController, ApiKeysState>(
      (ref) => throw UnimplementedError(),
    );

class ApiKeysController extends StateNotifier<ApiKeysState> {
  ApiKeysController() : super(const ApiKeysState.initial());

  Future<void> load() => throw UnimplementedError();

  Future<ApiKey?> createKey(String name) => throw UnimplementedError();

  Future<void> deleteKey(String id) => throw UnimplementedError();
}
