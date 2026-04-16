enum AuthStatus {
  initial,
  authenticated,
  unauthenticated,
}

class AuthState {
  const AuthState({
    required this.status,
    this.token,
  });

  factory AuthState.initial() => const AuthState(status: AuthStatus.initial);
  factory AuthState.authenticated(String token) => AuthState(status: AuthStatus.authenticated, token: token);
  factory AuthState.unauthenticated() => const AuthState(status: AuthStatus.unauthenticated);

  final AuthStatus status;
  final String? token;

  bool get isAuthenticated => status == AuthStatus.authenticated;
}
