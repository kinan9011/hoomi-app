import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_api/api.dart';
import '../../../services/api_client_provider.dart';
import 'auth_controller.dart';
import '../../settings/data/settings_repository.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    setState(() => _isLoading = true);
    try {
      final apiClient = ref.read(hoomiApiProvider);
      final authApi = AuthenticationApi(apiClient);
      
      // Call AuthAPI. POST /v1/auth/jwt/login expects form data for OAuth2PasswordRequestForm
      // Hoomi build generated this via OpenApi. Let's use it.
      final response = await authApi.v1UsersLoginPost(
        username: _emailController.text,
        password: _passwordController.text,
      );

      final token = response?.token;
      if (token != null) {
        // Use AuthController to handle state and persistence
        await ref.read(authControllerProvider.notifier).setAuthenticated(token);
        // GoRouter redirect will handle navigation to '/'
      } else {
        _showError('Did not receive an access token.');
      }
    } catch (e) {
      _showError('Login failed. Please check credentials or server URL.');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  void _checkSelfHostSetting() {
    final settingsRepo = ref.read(settingsRepositoryProvider);
    if (settingsRepo.isSelfHostUnlocked) {
      context.push('/settings/server');
    } else {
      context.push('/settings/paywall');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
        actions: [
          IconButton(
            icon: const Icon(Icons.dns),
            tooltip: 'Server Settings',
            onPressed: _checkSelfHostSetting,
          )
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Welcome to Hoomi',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 32),
              TextField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _passwordController,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _login,
                  child: _isLoading 
                      ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                      : const Text('Login'),
                ),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () {
                  // Registration placeholder
                },
                child: const Text('Don\'t have an account? Register'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
