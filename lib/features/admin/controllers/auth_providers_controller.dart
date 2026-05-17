import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/admin_repository.dart';
import '../models/admin_models.dart';

class AuthProvidersState {
  const AuthProvidersState({
    required this.providers,
    this.sectionError,
    this.deletingId,
  });

  const AuthProvidersState.initial()
      : providers = const AsyncLoading(),
        sectionError = null,
        deletingId = null;

  final AsyncValue<List<AuthProvider>> providers;
  final String? sectionError;
  final String? deletingId;

  AuthProvidersState copyWith({
    AsyncValue<List<AuthProvider>>? providers,
    String? sectionError,
    bool clearSectionError = false,
    String? deletingId,
    bool clearDeletingId = false,
  }) {
    return AuthProvidersState(
      providers: providers ?? this.providers,
      sectionError: clearSectionError ? null : (sectionError ?? this.sectionError),
      deletingId: clearDeletingId ? null : (deletingId ?? this.deletingId),
    );
  }
}

final authProvidersControllerProvider =
    StateNotifierProvider<AuthProvidersController, AuthProvidersState>(
      (ref) => AuthProvidersController(
        repository: ref.read(adminRepositoryProvider),
      )..load(),
    );

class AuthProvidersController extends StateNotifier<AuthProvidersState> {
  AuthProvidersController({required AdminRepository repository})
      : _repository = repository,
        super(const AuthProvidersState.initial());

  final AdminRepository _repository;

  Future<void> load() async {
    throw UnimplementedError();
  }

  Future<void> createProvider(AuthProviderInput input) async {
    throw UnimplementedError();
  }

  Future<void> updateProvider(String id, AuthProviderInput input) async {
    throw UnimplementedError();
  }

  Future<void> deleteProvider(String id) async {
    throw UnimplementedError();
  }
}
