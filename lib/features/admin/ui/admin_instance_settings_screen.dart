import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/biometric/biometric_gate.dart';
import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../data/admin_repository.dart';

class AdminInstanceSettingsScreen extends ConsumerStatefulWidget {
  const AdminInstanceSettingsScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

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
  final _formKey = GlobalKey<FormState>();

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
        _error = AppLocalizations.of(context)!.adminInstanceSettingsLoadError;
        _isLoading = false;
      });
    }
  }

  Future<void> _save() async {
    if (_isSaving || !_formKey.currentState!.validate()) return;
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
        'maxCollectionsPerUser': int.parse(_maxCollectionsCtrl.text.trim()),
        'maxMembersPerCollection': int.parse(_maxMembersCtrl.text.trim()),
        'defaultStorageLimit': int.parse(_storageLimitCtrl.text.trim()),
        'subscriptionsEnabled': _subscriptionsEnabled,
        'subscriptionGracePeriodHours': int.parse(_graceHoursCtrl.text.trim()),
        'ownerRoleManagementEnabled': _ownerRoleManagementEnabled,
        'selfSelectFreeTierEnabled': _selfSelectFreeTierEnabled,
        'landingPageEnabled': _landingPageEnabled,
      };
      await ref.read(adminRepositoryProvider).updateInstanceSettings(settings);
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.adminInstanceSettingsSaved)));
    } catch (e) {
      printLog('[AdminInstanceSettingsScreen] _save: $e');
      if (!mounted) return;
      setState(
        () => _error = AppLocalizations.of(
          context,
        )!.adminInstanceSettingsSaveError,
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (_isLoading) {
      return const Scaffold(body: LoadingView());
    }

    return Scaffold(
      // appBar: widget.showAppBar ? _buildAppBar(context) : null,
      // AdminShell currently owns this page's title and navigation.
      bottomNavigationBar: HoomiOneUiBottomActionBar(
        child: FilledButton(
          onPressed: _isSaving ? null : _save,
          child: _isSaving
              ? const SizedBox.square(
                  dimension: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(l10n.adminSaveChanges),
        ),
      ),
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
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.adminInstanceRegistrationSection,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        SwitchListTile(
                          title: Text(l10n.adminRegistrationEnabled),
                          value: _registrationEnabled,
                          onChanged: (v) =>
                              setState(() => _registrationEnabled = v),
                          contentPadding: EdgeInsets.zero,
                        ),
                        SwitchListTile(
                          title: Text(l10n.adminInviteOnly),
                          value: _inviteOnly,
                          onChanged: (v) => setState(() => _inviteOnly = v),
                          contentPadding: EdgeInsets.zero,
                        ),
                        SwitchListTile(
                          title: Text(l10n.adminRequireTwoFactor),
                          value: _require2fa,
                          onChanged: (v) => setState(() => _require2fa = v),
                          contentPadding: EdgeInsets.zero,
                        ),
                        const SizedBox(height: HoomiSpacing.lg),

                        Text(
                          l10n.adminInstanceLocalizationSection,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: HoomiSpacing.sm),
                        TextFormField(
                          controller: _defaultCurrencyCtrl,
                          enabled: !_isSaving,
                          decoration: InputDecoration(
                            labelText: l10n.adminDefaultCurrency,
                            hintText: l10n.adminDefaultCurrencyHint,
                          ),
                          textCapitalization: TextCapitalization.characters,
                          textInputAction: TextInputAction.next,
                          validator: (value) => _validateRequired(value, l10n),
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        TextFormField(
                          controller: _defaultTimezoneCtrl,
                          enabled: !_isSaving,
                          decoration: InputDecoration(
                            labelText: l10n.adminDefaultTimezone,
                            hintText: l10n.adminDefaultTimezoneHint,
                          ),
                          textInputAction: TextInputAction.next,
                          validator: (value) => _validateRequired(value, l10n),
                        ),
                        const SizedBox(height: HoomiSpacing.lg),

                        Text(
                          l10n.adminInstanceLimitsSection,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: HoomiSpacing.sm),
                        TextFormField(
                          controller: _maxCollectionsCtrl,
                          enabled: !_isSaving,
                          decoration: InputDecoration(
                            labelText: l10n.adminMaxCollectionsPerUser,
                          ),
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          textInputAction: TextInputAction.next,
                          validator: (value) =>
                              _validateNonNegative(value, l10n),
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        TextFormField(
                          controller: _maxMembersCtrl,
                          enabled: !_isSaving,
                          decoration: InputDecoration(
                            labelText: l10n.adminMaxMembersPerCollection,
                          ),
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          textInputAction: TextInputAction.next,
                          validator: (value) =>
                              _validateNonNegative(value, l10n),
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        TextFormField(
                          controller: _storageLimitCtrl,
                          enabled: !_isSaving,
                          decoration: InputDecoration(
                            labelText: l10n.adminStorageLimit,
                          ),
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          textInputAction: TextInputAction.next,
                          validator: (value) =>
                              _validateNonNegative(value, l10n),
                        ),
                        const SizedBox(height: HoomiSpacing.lg),

                        Text(
                          l10n.adminSubscriptionsTitle,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        SwitchListTile(
                          title: Text(l10n.adminSubscriptionsEnabled),
                          value: _subscriptionsEnabled,
                          onChanged: (v) =>
                              setState(() => _subscriptionsEnabled = v),
                          contentPadding: EdgeInsets.zero,
                        ),
                        TextFormField(
                          controller: _graceHoursCtrl,
                          enabled: !_isSaving,
                          decoration: InputDecoration(
                            labelText: l10n.adminGracePeriodHours,
                          ),
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          textInputAction: TextInputAction.next,
                          validator: (value) =>
                              _validateNonNegative(value, l10n),
                        ),
                        const SizedBox(height: HoomiSpacing.lg),

                        Text(
                          l10n.adminInstanceFeaturesSection,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        SwitchListTile(
                          title: Text(l10n.adminOwnerRoleManagementEnabled),
                          value: _ownerRoleManagementEnabled,
                          onChanged: (v) =>
                              setState(() => _ownerRoleManagementEnabled = v),
                          contentPadding: EdgeInsets.zero,
                        ),
                        SwitchListTile(
                          title: Text(l10n.adminSelfSelectFreeTier),
                          value: _selfSelectFreeTierEnabled,
                          onChanged: (v) =>
                              setState(() => _selfSelectFreeTierEnabled = v),
                          contentPadding: EdgeInsets.zero,
                        ),
                        SwitchListTile(
                          title: Text(l10n.adminLandingPageEnabled),
                          value: _landingPageEnabled,
                          onChanged: (v) =>
                              setState(() => _landingPageEnabled = v),
                          contentPadding: EdgeInsets.zero,
                        ),
                        const SizedBox(height: HoomiSpacing.xl),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String? _validateRequired(String? value, AppLocalizations l10n) {
    return value == null || value.trim().isEmpty
        ? l10n.requiredFieldError
        : null;
  }

  String? _validateNonNegative(String? value, AppLocalizations l10n) {
    final parsed = int.tryParse(value?.trim() ?? '');
    if (parsed == null || parsed < 0) return l10n.nonNegativeIntegerError;
    return null;
  }
}
