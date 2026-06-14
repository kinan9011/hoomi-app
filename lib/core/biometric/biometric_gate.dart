import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';

/// BiometricGate wraps sensitive content behind a biometric / device-PIN
/// authentication check (SEC-17).
///
/// Behaviour:
/// - initState calls _authenticate() immediately.
/// - If the device supports no authentication at all, content is shown
///   without blocking (graceful degradation: _unavailable = true).
/// - On PlatformException or any other error, content is shown gracefully.
/// - On failure (user cancelled / wrong finger), a locked UI with a
///   "Try Again" button is displayed.
class BiometricGate extends StatefulWidget {
  const BiometricGate({super.key, required this.child});

  final Widget child;

  @override
  State<BiometricGate> createState() => _BiometricGateState();
}

class _BiometricGateState extends State<BiometricGate> {
  final LocalAuthentication _auth = LocalAuthentication();

  bool _authenticated = false;
  bool _unavailable = false;
  bool _checking = true;

  @override
  void initState() {
    super.initState();
    _authenticate();
  }

  Future<void> _authenticate() async {
    setState(() => _checking = true);

    try {
      final canCheck = await _auth.canCheckBiometrics;
      final isSupported = await _auth.isDeviceSupported();

      if (!canCheck && !isSupported) {
        // Device has no authentication mechanism — show content (graceful degradation).
        if (mounted) {
          setState(() {
            _unavailable = true;
            _checking = false;
          });
        }
        return;
      }

      final result = await _auth.authenticate(
        localizedReason: 'Authenticate to access admin settings',
        options: const AuthenticationOptions(biometricOnly: false),
      );

      if (mounted) {
        setState(() {
          _authenticated = result;
          _checking = false;
        });
      }
    } on PlatformException {
      // Hardware error or plugin misconfiguration — degrade gracefully.
      if (mounted) {
        setState(() {
          _unavailable = true;
          _checking = false;
        });
      }
    } catch (_) {
      // Any other exception — degrade gracefully.
      if (mounted) {
        setState(() {
          _unavailable = true;
          _checking = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_authenticated || _unavailable) {
      return widget.child;
    }

    if (_checking) {
      return const Center(child: CircularProgressIndicator());
    }

    // Locked state — authentication failed or was cancelled.
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.lock_outline, size: 64),
          const SizedBox(height: 16),
          const Text('Authentication required'),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _authenticate,
            child: const Text('Try Again'),
          ),
        ],
      ),
    );
  }
}
