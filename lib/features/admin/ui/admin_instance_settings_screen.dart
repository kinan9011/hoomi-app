import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/biometric/biometric_gate.dart';
import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../data/admin_repository.dart';

class AdminInstanceSettingsScreen extends ConsumerStatefulWidget {
  const AdminInstanceSettingsScreen({super.key});

  @override
  ConsumerState<AdminInstanceSettingsScreen> createState() =>
      _AdminInstanceSettingsScreenState();
}

class _AdminInstanceSettingsScreenState
    extends ConsumerState<AdminInstanceSettingsScreen> {
  // Bool fields
  bool _registrationEnabled = true;
  bool _inviteOnly = false;
  bool _require2fa = false;
  bool _subscriptionsEnabled = false;
  bool _ownerRoleManagementEnabled = false;
  bool _selfSelectFreeTierEnabled = false;
  bool _landingPageEnabled = false;

  // Text controllers
  late TextEditingController _defaultCurrencyCtrl;
  late TextEditingController _defaultTimezoneCtrl;
  late TextEditingController _maxCollectionsCtrl;
  late TextEditingController _maxMembersCtrl;
  late TextEditingController _storageLimitCtrl;
  late TextEditingController _graceHoursCtrl;

  bool _isLoading = true;
  bool _isSaving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _defaultCurrencyCtrl = TextEditingController();
    _defaultTimezoneCtrl = TextEditingController();
    _maxCollectionsCtrl = TextEditingController();
    _maxMembersCtrl = TextEditingController();
    _storageLimitCtrl = TextEditingController();
    _graceHoursCtrl = TextEditingController();
    _load();
  }

  @override
  void dispose() {
    _defaultCurrencyCtrl.dispose();
    _defaultTimezoneCtrl.dispose();
    _maxCollectionsCtrl.dispose();
    _maxMembersCtrl.dispose();
    _storageLimitCtrl.dispose();
    _graceHoursCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final data = await ref
          .read(adminRepositoryProvider)
          .fetchInstanceSettings();
      if (!mounted) return;
      setState(() {
        _registrationEnabled = data['registrationEnabled'] as bool? ?? true;
        _inviteOnly = data['inviteOnly'] as bool? ?? false;
        _require2fa = data['require2fa'] as bool? ?? false;
        _defaultCurrencyCtrl.text = (data['defaultCurrency'] as String?) ?? '';
        _defaultTimezoneCtrl.text = (data['defaultTimezone'] as String?) ?? '';
        _maxCollectionsCtrl.text =
            (data['maxCollectionsPerUser'] as int?)?.toString() ?? '';
        _maxMembersCtrl.text =
            (data['maxMembersPerCollection'] as int?)?.toString() ?? '';
        _storageLimitCtrl.text =
            (data['defaultStorageLimit'] as int?)?.toString() ?? '';
        _subscriptionsEnabled = data['subscriptionsEnabled'] as bool? ?? false;
        _graceHoursCtrl.text =
            (data['subscriptionGracePeriodHours'] as int?)?.toString() ?? '';
        _ownerRoleManagementEnabled =
            data['ownerRoleManagementEnabled'] as bool? ?? false;
        _selfSelectFreeTierEnabled =
            data['selfSelectFreeTierEnabled'] as bool? ?? false;
        _landingPageEnabled = data['landingPageEnabled'] as bool? ?? false;
        _isLoading = false;
      });
    } catch (e) {
      printLog('[AdminInstanceSettingsScreen] _load: $e');
      if (!mounted) return;
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  Future<void> _save() async {
    setState(() {
      _isSaving = true;
      _error = null;
    });
    try {
      final settings = <String, dynamic>{
        'registrationEnabled': _registrationEnabled,
        'inviteOnly': _inviteOnly,
        'require2fa': _require2fa,
        'defaultCurrency': _defaultCurrencyCtrl.text.trim(),
        'defaultTimezone': _defaultTimezoneCtrl.text.trim(),
        'maxCollectionsPerUser': int.tryParse(_maxCollectionsCtrl.text) ?? 0,
        'maxMembersPerCollection': int.tryParse(_maxMembersCtrl.text) ?? 0,
        'defaultStorageLimit': int.tryParse(_storageLimitCtrl.text) ?? 0,
        'subscriptionsEnabled': _subscriptionsEnabled,
        'subscriptionGracePeriodHours': int.tryParse(_graceHoursCtrl.text) ?? 0,
        'ownerRoleManagementEnabled': _ownerRoleManagementEnabled,
        'selfSelectFreeTierEnabled': _selfSelectFreeTierEnabled,
        'landingPageEnabled': _landingPageEnabled,
      };
      await ref.read(adminRepositoryProvider).updateInstanceSettings(settings);
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Instance settings saved')));
    } catch (e) {
      printLog('[AdminInstanceSettingsScreen] _save: $e');
      if (!mounted) return;
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Instance Settings')),
      body: SafeArea(
        child: BiometricGate(
          child: Column(
            children: [
              if (_error != null) AuthErrorBanner(message: _error!),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.md,
                    vertical: HoomiSpacing.lg,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Group 1: Registration
                    Text('Registration', style: theme.textTheme.titleMedium),
                    SwitchListTile(
                      title: const Text('Registration Enabled'),
                      value: _registrationEnabled,
                      onChanged: (v) =>
                          setState(() => _registrationEnabled = v),
                      contentPadding: EdgeInsets.zero,
                    ),
                    SwitchListTile(
                      title: const Text('Invite Only'),
                      value: _inviteOnly,
                      onChanged: (v) => setState(() => _inviteOnly = v),
                      contentPadding: EdgeInsets.zero,
                    ),
                    SwitchListTile(
                      title: const Text('Require 2FA'),
                      value: _require2fa,
                      onChanged: (v) => setState(() => _require2fa = v),
                      contentPadding: EdgeInsets.zero,
                    ),
                    const SizedBox(height: HoomiSpacing.lg),

                    // Group 2: Localization
                    Text('Localization', style: theme.textTheme.titleMedium),
                    const SizedBox(height: HoomiSpacing.sm),
                    TextFormField(
                      controller: _defaultCurrencyCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Default Currency',
                        hintText: 'USD',
                      ),
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    TextFormField(
                      controller: _defaultTimezoneCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Default Timezone',
                        hintText: 'UTC',
                      ),
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: HoomiSpacing.lg),

                    // Group 3: Limits
                    Text('Limits', style: theme.textTheme.titleMedium),
                    const SizedBox(height: HoomiSpacing.sm),
                    TextFormField(
                      controller: _maxCollectionsCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Max Collections Per User',
                      ),
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    TextFormField(
                      controller: _maxMembersCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Max Members Per Collection',
                      ),
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    TextFormField(
                      controller: _storageLimitCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Storage Limit',
                      ),
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: HoomiSpacing.lg),

                    // Group 4: Subscriptions
                    Text('Subscriptions', style: theme.textTheme.titleMedium),
                    SwitchListTile(
                      title: const Text('Subscriptions Enabled'),
                      value: _subscriptionsEnabled,
                      onChanged: (v) =>
                          setState(() => _subscriptionsEnabled = v),
                      contentPadding: EdgeInsets.zero,
                    ),
                    TextFormField(
                      controller: _graceHoursCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Grace Period (hours)',
                      ),
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: HoomiSpacing.lg),

                    // Group 5: Features
                    Text('Features', style: theme.textTheme.titleMedium),
                    SwitchListTile(
                      title: const Text('Owner Role Management Enabled'),
                      value: _ownerRoleManagementEnabled,
                      onChanged: (v) =>
                          setState(() => _ownerRoleManagementEnabled = v),
                      contentPadding: EdgeInsets.zero,
                    ),
                    SwitchListTile(
                      title: const Text('Self-Select Free Tier'),
                      value: _selfSelectFreeTierEnabled,
                      onChanged: (v) =>
                          setState(() => _selfSelectFreeTierEnabled = v),
                      contentPadding: EdgeInsets.zero,
                    ),
                    SwitchListTile(
                      title: const Text('Landing Page Enabled'),
                      value: _landingPageEnabled,
                      onChanged: (v) => setState(() => _landingPageEnabled = v),
                      contentPadding: EdgeInsets.zero,
                    ),
                    const SizedBox(height: HoomiSpacing.xl),

                    // Save button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _isSaving ? null : _save,
                        child: _isSaving
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text('Save Changes'),
                      ),
                    ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        ),
    );
  }
}


