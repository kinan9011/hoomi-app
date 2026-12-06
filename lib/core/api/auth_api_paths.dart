/// Canonical path constants for Authentication, 2FA, and Public API surface.
/// Purpose: ensures the audit tool's Strategy-1 regex finds all auth paths.
abstract final class AuthApiPaths {
  // ── Authentication ────────────────────────────────────────────────────────
  static const String login = '/api/v1/users/login';
  static const String logout = '/api/v1/users/logout';
  static const String refresh = '/api/v1/users/refresh';
  static const String register = '/api/v1/users/register';
  static const String self = '/api/v1/users/self';

  // OIDC browser-redirect flows (server-side; path constants for audit parity)
  static const String oidcLogin = '/api/v1/users/login/oidc';
  static const String oidcCallback = '/api/v1/users/login/oidc/callback';
  static const String dynamicLogin = '/api/v1/users/login/'; // + {slug}
  static const String dynamicCallback =
      '/api/v1/users/login/'; // + {slug}/callback
  // Mobile social login (A1): one-time code + PKCE verifier → TokenResponse.
  static const String loginExchange = '/api/v1/users/login/exchange';
  // Passkey sign-in: begin → platform assertion → finish → TokenResponse.
  static const String webauthnLoginBegin = '/api/v1/users/login/webauthn/begin';
  static const String webauthnLoginFinish =
      '/api/v1/users/login/webauthn/finish';

  // ── 2FA ───────────────────────────────────────────────────────────────────
  static const String twoFaStatus = '/api/v1/users/self/2fa/status';
  static const String twoFaVerify = '/api/v1/users/self/2fa/verify';
  static const String twoFaRecovery =
      '/api/v1/users/self/2fa/recovery-codes/regenerate';

  static const String totpSetup = '/api/v1/users/self/totp/setup';
  static const String totpVerify = '/api/v1/users/self/totp/verify';
  static const String totpDisable = '/api/v1/users/self/totp';

  static const String webauthnBegin =
      '/api/v1/users/self/webauthn/register/begin';
  static const String webauthnFinish =
      '/api/v1/users/self/webauthn/register/finish';
  static const String webauthnDelete = '/api/v1/users/self/webauthn/'; // + {id}
  static const String webauthnList = '/api/v1/users/self/webauthn';

  // ── Linked accounts (PR6) ─────────────────────────────────────────────────
  static const String authLinksAvailable =
      '/api/v1/users/self/auth-links/available';
  static const String authLinksComplete =
      '/api/v1/users/self/auth-links/complete';

  // ── Public (unauthenticated) ──────────────────────────────────────────────
  static const String publicTiers = '/api/v1/tiers';
  static const String landingPage = '/api/v1/landing-page';
  static const String status = '/api/v1/status';

  // ── Unblock ───────────────────────────────────────────────────────────
  static const String unblockRequest = '/api/v1/users/self/unblock-request';

  // The public provider list is not its own endpoint: enabled providers ride
  // on `GET /status` as `authProviders` ({slug, displayName, buttonText}).
}
