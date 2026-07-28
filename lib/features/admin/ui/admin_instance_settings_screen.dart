import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/biometric/biometric_gate.dart';
import '../../../core/logging/logs.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/admin_repository.dart';
import 'widgets/admin_section_body.dart';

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
  final _formKey = GlobalKey<FormState>();
  final _defaultCurrencyController = TextEditingController();
  final _defaultTimezoneController = TextEditingController();
  final _maxCollectionsController = TextEditingController();
  final _maxMembersController = TextEditingController();
  final _storageLimitController = TextEditingController();
  final _graceHoursController = TextEditingController();

  bool _registrationEnabled = true;
  bool _inviteOnly = false;
  bool _requireTwoFactor = false;
  bool _subscriptionsEnabled = false;
  bool _ownerRoleManagementEnabled = false;
  bool _selfSelectFreeTierEnabled = false;
  bool _landingPageEnabled = false;
  bool _isLoading = true;
  bool _isSaving = false;
  bool _loadFailed = false;
  bool _saveFailed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _defaultCurrencyController.dispose();
    _defaultTimezoneController.dispose();
    _maxCollectionsController.dispose();
    _maxMembersController.dispose();
    _storageLimitController.dispose();
    _graceHoursController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    if (_isLoading && !_loadFailed) {
      // Initial loading state is already active.
    } else {
      setState(() {
        _isLoading = true;
        _loadFailed = false;
      });
    }
    try {
      final data = await ref
          .read(adminRepositoryProvider)
          .fetchInstanceSettings();
      if (!mounted) return;
      setState(() {
        _registrationEnabled = data['registrationEnabled'] as bool? ?? true;
        _inviteOnly = data['inviteOnly'] as bool? ?? false;
        _requireTwoFactor = data['require2fa'] as bool? ?? false;
        _defaultCurrencyController.text =
            (data['defaultCurrency'] as String?) ?? '';
        _defaultTimezoneController.text =
            (data['defaultTimezone'] as String?) ?? '';
        _maxCollectionsController.text =
            (data['maxCollectionsPerUser'] as int?)?.toString() ?? '';
        _maxMembersController.text =
            (data['maxMembersPerCollection'] as int?)?.toString() ?? '';
        _storageLimitController.text =
            (data['defaultStorageLimit'] as int?)?.toString() ?? '';
        _subscriptionsEnabled = data['subscriptionsEnabled'] as bool? ?? false;
        _graceHoursController.text =
            (data['subscriptionGracePeriodHours'] as int?)?.toString() ?? '';
        _ownerRoleManagementEnabled =
            data['ownerRoleManagementEnabled'] as bool? ?? false;
        _selfSelectFreeTierEnabled =
            data['selfSelectFreeTierEnabled'] as bool? ?? false;
        _landingPageEnabled = data['landingPageEnabled'] as bool? ?? false;
        _isLoading = false;
        _loadFailed = false;
        _saveFailed = false;
      });
    } catch (error, stackTrace) {
      printError(
        error,
        stackTrace,
        '[AdminInstanceSettingsScreen] load failed',
      );
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _loadFailed = true;
      });
    }
  }

  Future<void> _save() async {
    final formState = _formKey.currentState;
    if (_isSaving || formState == null || !formState.validate()) return;
    setState(() {
      _isSaving = true;
      _saveFailed = false;
    });
    try {
      await ref.read(adminRepositoryProvider).updateInstanceSettings({
        'registrationEnabled': _registrationEnabled,
        'inviteOnly': _inviteOnly,
        'require2fa': _requireTwoFactor,
        'defaultCurrency': _defaultCurrencyController.text.trim(),
        'defaultTimezone': _defaultTimezoneController.text.trim(),
        'maxCollectionsPerUser': int.parse(
          _maxCollectionsController.text.trim(),
        ),
        'maxMembersPerCollection': int.parse(_maxMembersController.text.trim()),
        'defaultStorageLimit': int.parse(_storageLimitController.text.trim()),
        'subscriptionsEnabled': _subscriptionsEnabled,
        'subscriptionGracePeriodHours': int.parse(
          _graceHoursController.text.trim(),
        ),
        'ownerRoleManagementEnabled': _ownerRoleManagementEnabled,
        'selfSelectFreeTierEnabled': _selfSelectFreeTierEnabled,
        'landingPageEnabled': _landingPageEnabled,
      });
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.adminInstanceSettingsSaved)));
    } catch (error, stackTrace) {
      printError(
        error,
        stackTrace,
        '[AdminInstanceSettingsScreen] save failed',
      );
      if (mounted) setState(() => _saveFailed = true);
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      // appBar: widget.showAppBar ? _buildAppBar(context) : null,
      // When optional app bar support is enabled, do not duplicate the save
      // action provided by this input-related bottom action bar.
      bottomNavigationBar: !_isLoading && !_loadFailed
          ? HoomiOneUiBottomActionBar(
              child: FilledButton(
                onPressed: _isSaving ? null : _save,
                child: _isSaving
                    ? const SizedBox.square(
                        dimension: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(l10n.adminSaveChanges),
              ),
            )
          : null,
      body: BiometricGate(
        child: AdminSectionBody(
          title: l10n.adminInstanceSettingsTitle,
          subtitle: l10n.adminInstanceSettingsSubtitle,
          maxWidth: HoomiOneUi.formMaxContentWidth,
          errorMessage: _saveFailed
              ? l10n.adminInstanceSettingsSaveError
              : null,
          retryLabel: l10n.retry,
          onRetry: _save,
          slivers: _isLoading
              ? const [
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: LoadingView(),
                  ),
                ]
              : _loadFailed
              ? [
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: ErrorView(
                      message: l10n.adminInstanceSettingsLoadError,
                      retryLabel: l10n.retry,
                      onRetry: _load,
                    ),
                  ),
                ]
              : [SliverToBoxAdapter(child: _buildForm(context))],
        ),
      ),
    );
  }

  Widget _buildForm(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        children: [
          HoomiOneUiFormSection(
            title: l10n.adminInstanceRegistrationSection,
            description: l10n.adminInstanceRegistrationDescription,
            focus: true,
            child: Column(
              children: [
                _switch(
                  title: l10n.adminRegistrationEnabled,
                  value: _registrationEnabled,
                  onChanged: (value) =>
                      setState(() => _registrationEnabled = value),
                ),
                _switch(
                  title: l10n.adminInviteOnly,
                  value: _inviteOnly,
                  onChanged: (value) => setState(() => _inviteOnly = value),
                ),
                _switch(
                  title: l10n.adminRequireTwoFactor,
                  value: _requireTwoFactor,
                  onChanged: (value) =>
                      setState(() => _requireTwoFactor = value),
                ),
              ],
            ),
          ),
          const SizedBox(height: HoomiOneUi.sectionSpacing),
          HoomiOneUiFormSection(
            title: l10n.adminInstanceLocalizationSection,
            description: l10n.adminInstanceLocalizationDescription,
            child: LayoutBuilder(
              builder: (context, constraints) =>
                  _responsiveFields(constraints, [
                    TextFormField(
                      controller: _defaultCurrencyController,
                      enabled: !_isSaving,
                      decoration: InputDecoration(
                        labelText: l10n.adminDefaultCurrency,
                        hintText: l10n.adminDefaultCurrencyHint,
                      ),
                      textCapitalization: TextCapitalization.characters,
                      textInputAction: TextInputAction.next,
                      validator: (value) => _validateRequired(value, l10n),
                    ),
                    TextFormField(
                      controller: _defaultTimezoneController,
                      enabled: !_isSaving,
                      decoration: InputDecoration(
                        labelText: l10n.adminDefaultTimezone,
                        hintText: l10n.adminDefaultTimezoneHint,
                      ),
                      textInputAction: TextInputAction.next,
                      validator: (value) => _validateRequired(value, l10n),
                    ),
                  ]),
            ),
          ),
          const SizedBox(height: HoomiOneUi.sectionSpacing),
          HoomiOneUiFormSection(
            title: l10n.adminInstanceLimitsSection,
            description: l10n.adminInstanceLimitsDescription,
            child: LayoutBuilder(
              builder: (context, constraints) =>
                  _responsiveFields(constraints, [
                    _integerField(
                      controller: _maxCollectionsController,
                      label: l10n.adminMaxCollectionsPerUser,
                      l10n: l10n,
                    ),
                    _integerField(
                      controller: _maxMembersController,
                      label: l10n.adminMaxMembersPerCollection,
                      l10n: l10n,
                    ),
                    _integerField(
                      controller: _storageLimitController,
                      label: l10n.adminStorageLimit,
                      l10n: l10n,
                    ),
                  ]),
            ),
          ),
          const SizedBox(height: HoomiOneUi.sectionSpacing),
          HoomiOneUiFormSection(
            title: l10n.adminSubscriptionsTitle,
            description: l10n.adminInstanceSubscriptionsDescription,
            child: Column(
              children: [
                _switch(
                  title: l10n.adminSubscriptionsEnabled,
                  value: _subscriptionsEnabled,
                  onChanged: (value) =>
                      setState(() => _subscriptionsEnabled = value),
                ),
                _integerField(
                  controller: _graceHoursController,
                  label: l10n.adminGracePeriodHours,
                  l10n: l10n,
                ),
              ],
            ),
          ),
          const SizedBox(height: HoomiOneUi.sectionSpacing),
          HoomiOneUiFormSection(
            title: l10n.adminInstanceFeaturesSection,
            description: l10n.adminInstanceFeaturesDescription,
            child: Column(
              children: [
                _switch(
                  title: l10n.adminOwnerRoleManagementEnabled,
                  value: _ownerRoleManagementEnabled,
                  onChanged: (value) =>
                      setState(() => _ownerRoleManagementEnabled = value),
                ),
                _switch(
                  title: l10n.adminSelfSelectFreeTier,
                  value: _selfSelectFreeTierEnabled,
                  onChanged: (value) =>
                      setState(() => _selfSelectFreeTierEnabled = value),
                ),
                _switch(
                  title: l10n.adminLandingPageEnabled,
                  value: _landingPageEnabled,
                  onChanged: (value) =>
                      setState(() => _landingPageEnabled = value),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _switch({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return SwitchListTile(
      title: Text(title),
      value: value,
      contentPadding: EdgeInsets.zero,
      onChanged: _isSaving ? null : onChanged,
    );
  }

  Widget _integerField({
    required TextEditingController controller,
    required String label,
    required AppLocalizations l10n,
  }) {
    return TextFormField(
      controller: controller,
      enabled: !_isSaving,
      decoration: InputDecoration(labelText: label),
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      textInputAction: TextInputAction.next,
      validator: (value) => _validateNonNegative(value, l10n),
    );
  }

  Widget _responsiveFields(BoxConstraints constraints, List<Widget> fields) {
    if (constraints.maxWidth < 720 || HoomiOneUi.isLargeText(context)) {
      return Column(
        children: [
          for (var index = 0; index < fields.length; index++) ...[
            fields[index],
            if (index != fields.length - 1)
              const SizedBox(height: HoomiOneUi.internalPadding),
          ],
        ],
      );
    }
    return Wrap(
      spacing: HoomiOneUi.internalPadding,
      runSpacing: HoomiOneUi.internalPadding,
      children: [
        for (final field in fields)
          SizedBox(width: (constraints.maxWidth - 16) / 2, child: field),
      ],
    );
  }

  String? _validateRequired(String? value, AppLocalizations l10n) {
    return value == null || value.trim().isEmpty
        ? l10n.requiredFieldError
        : null;
  }

  String? _validateNonNegative(String? value, AppLocalizations l10n) {
    final parsed = int.tryParse(value?.trim() ?? '');
    return parsed == null || parsed < 0 ? l10n.nonNegativeIntegerError : null;
  }
}
