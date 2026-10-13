import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../auth/data/social_login.dart';
import 'security_repository.dart';

enum AuthLinkOutcome { linked, alreadyLinked, failed }

/// Links another sign-in provider from the app (PR6): open the provider in
/// the browser, come back on `hoomi://auth/linked`, then commit the one-time
/// code with the PKCE verifier. Not autoDispose — the verifier has to outlive
/// the security screen while the browser is in front. The state is the last
/// outcome, for the screen to report and then [consume].
class AuthLinkFlow extends StateNotifier<AuthLinkOutcome?> {
  AuthLinkFlow(this._ref) : super(null);

  final Ref _ref;
  String? _verifier;

  /// Returns false when the flow could not start or the browser didn't open.
  Future<bool> begin(String slug) async {
    final pkce = Pkce.generate();
    try {
      final url = await _ref
          .read(securityRepositoryProvider)
          .initiateAuthLink(slug, codeChallenge: pkce.challenge);
      _verifier = pkce.verifier;
      return await _ref.read(externalUrlLauncherProvider)(Uri.parse(url));
    } catch (e, st) {
      printError(e, st, '[AuthLinkFlow] begin failed');
      return false;
    }
  }

  /// Handles `hoomi://auth/linked?status=pending&code=…` (or
  /// `?status=error&code=auth_failed|link_expired`).
  Future<void> complete(Uri callback) async {
    final verifier = _verifier;
    _verifier = null;
    final query = callback.queryParameters;
    final code = query['code'] ?? '';
    if (query['status'] != 'pending' || code.isEmpty || verifier == null) {
      state = AuthLinkOutcome.failed;
      return;
    }
    try {
      await _ref
          .read(securityRepositoryProvider)
          .completeAuthLink(code: code, codeVerifier: verifier);
      state = AuthLinkOutcome.linked;
    } on AppException catch (e) {
      printLog('[AuthLinkFlow] complete failed: $e (${e.code})');
      state = switch (e.code) {
        'link_already_used' || 'oidc_already_linked' =>
          AuthLinkOutcome.alreadyLinked,
        _ => AuthLinkOutcome.failed,
      };
    } catch (e, st) {
      printError(e, st, '[AuthLinkFlow] complete failed');
      state = AuthLinkOutcome.failed;
    }
  }

  void consume() => state = null;
}

final authLinkFlowProvider =
    StateNotifierProvider<AuthLinkFlow, AuthLinkOutcome?>(AuthLinkFlow.new);
