import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/auth_repository.dart';
import '../domain/auth_state.dart';

class AuthController extends Notifier<AuthState> implements Listenable {
  final List<VoidCallback> _listeners = [];

  @override
  void addListener(VoidCallback listener) {
    _listeners.add(listener);
  }

  @override
  void removeListener(VoidCallback listener) {
    _listeners.remove(listener);
  }

  @override
  AuthState build() {
    // We can't use async in build directly, but we can trigger it.
    // However, it's better to load the token before we decide the initial state
    // but Riverpod 2 Notifiers must return synchronously.
    
    // Trigger initial load
    Future.microtask(() => loadInitialState());
    
    return AuthState.initial();
  }

  @override
  set state(AuthState value) {
    super.state = value;
    for (final listener in _listeners) {
      listener();
    }
  }

  Future<void> loadInitialState() async {
    final authRepo = ref.read(authRepositoryProvider);
    
    // Perform migration first
    await authRepo.migrateFromSharedPreferences();
    
    final token = await authRepo.authToken;
    if (token != null) {
      state = AuthState.authenticated(token);
    } else {
      state = AuthState.unauthenticated();
    }
  }

  Future<void> setAuthenticated(String token) async {
    final authRepo = ref.read(authRepositoryProvider);
    await authRepo.setAuthToken(token);
    state = AuthState.authenticated(token);
  }

  Future<void> logout() async {
    final authRepo = ref.read(authRepositoryProvider);
    await authRepo.clearAuthToken();
    state = AuthState.unauthenticated();
  }
}

final authControllerProvider = NotifierProvider<AuthController, AuthState>(AuthController.new);
