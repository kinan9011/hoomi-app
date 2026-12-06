import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';

import '../../l10n/app_localizations.dart';

/// BiometricGate wraps sensitive content behind a biometric / device-PIN
/// authentication check (SEC-17).
///
/// Behaviour:
/// - Authenticates on first build and again when the app returns from the
///   background.
/// - Content is shown without a prompt only when the device has no
///   authentication mechanism at all (graceful degradation).
/// - Every other outcome — cancel, failure, biometric lockout, an unexpected
///   plugin error — keeps the content locked behind a "Retry" button.
class BiometricGate extends StatefulWidget {
  const BiometricGate({super.key, required this.child, this.localAuth});

  final Widget child;

  /// Injectable for tests; defaults to a real [LocalAuthentication].
  final LocalAuthentication? localAuth;

  @override
  State<BiometricGate> createState() => _BiometricGateState();
}

class _BiometricGateState extends State<BiometricGate>
    with WidgetsBindingObserver {
  /// Platform errors that mean "this device cannot authenticate at all".
  /// Lockout codes are deliberately absent: they must not unlock the gate.
  static const Set<LocalAuthExceptionCode> _unavailableCodes = {
    LocalAuthExceptionCode.noCredentialsSet,
    LocalAuthExceptionCode.noBiometricsEnrolled,
    LocalAuthExceptionCode.noBiometricHardware,
  };

  /// Same meaning for the failures local_auth 3 still reports as
  /// [PlatformException] (the pre-3.0 string codes).
  static const Set<String> _unavailablePlatformCodes = {
    'NotAvailable',
    'NotEnrolled',
    'PasscodeNotSet',
    'OtherOperatingSystem',
  };

  late final LocalAuthentication _auth =
      widget.localAuth ?? LocalAuthentication();

  bool _authenticated = false;
  bool _unavailable = false;
  bool _checking = true;
  bool _lockOnResume = false;
  bool _inFlight = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _authenticate();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // The system auth UI itself backgrounds the app on some devices; ignore
    // lifecycle changes while a prompt is up.
    if (_checking || _unavailable) return;
    if (state == AppLifecycleState.paused && _authenticated) {
      _lockOnResume = true;
    } else if (state == AppLifecycleState.resumed && _lockOnResume) {
      _lockOnResume = false;
      setState(() => _authenticated = false);
      _authenticate();
    }
  }

  Future<void> _authenticate() async {
    // A second prompt while one is up fails with `auth_in_progress`.
    if (!mounted || _inFlight) return;
    _inFlight = true;
    setState(() => _checking = true);

    var authenticated = false;
    var unavailable = false;
    try {
      final canCheck = await _auth.canCheckBiometrics;
      final isSupported = await _auth.isDeviceSupported();

      if (!canCheck && !isSupported) {
        unavailable = true;
      } else if (mounted) {
        // Read after the first await: _authenticate also runs from initState.
        authenticated = await _auth.authenticate(
          localizedReason: AppLocalizations.of(context)!.biometricAdminReason,
        );
      }
    } on LocalAuthException catch (e) {
      unavailable = _unavailableCodes.contains(e.code);
    } on PlatformException catch (e) {
      unavailable = _unavailablePlatformCodes.contains(e.code);
    } catch (_) {
      // Unknown failure: stay locked; the user can retry.
    } finally {
      _inFlight = false;
    }

    if (!mounted) return;
    setState(() {
      _authenticated = authenticated;
      _unavailable = unavailable;
      _checking = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_authenticated || _unavailable) {
      return widget.child;
    }

    if (_checking) {
      return const Center(child: CircularProgressIndicator());
    }

    // Locked state — authentication failed, was cancelled or is locked out.
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.lock_outline, size: 64),
          const SizedBox(height: 16),
          Text(AppLocalizations.of(context)!.biometricAuthRequired),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _authenticate,
            child: Text(AppLocalizations.of(context)!.retry),
          ),
        ],
      ),
    );
  }
}
