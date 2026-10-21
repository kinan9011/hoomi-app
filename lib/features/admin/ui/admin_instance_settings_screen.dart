import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:local_auth/local_auth.dart';

import '../../../core/biometric/biometric_gate.dart';
import '../../../core/logging/logs.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/admin_repository.dart';
import 'widgets/admin_form_helpers.dart';
import 'widgets/admin_section_body.dart';

final _timePattern = RegExp(r'^([01]\d|2[0-3]):[0-5]\d$');

/// Instance-wide settings (GET/PUT /api/v1/admin/settings,
/// `repo.InstanceSettings`). The backend merges PUT bodies into the stored
/// settings, so only the fields shown here are sent.
class AdminInstanceSettingsScreen extends ConsumerStatefulWidget {
  const AdminInstanceSettingsScreen({
    super.key,
    // this.showAppBar = true,
    @visibleForTesting this.localAuth,
  });

  // final bool showAppBar;

  /// Injected by tests; defaults to the platform authenticator.
  final LocalAuthentication? localAuth;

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
  final _maintenanceTimeController = TextEditingController();
  final _retentionDaysController = TextEditingController();

  bool _registrationEnabled = true;
  bool _inviteOnly = false;
  bool _requireTwoFactor = false;
  bool _subscriptionsEnabled = false;
  bool _ownerRoleManagementEnabled = false;
  bool _selfSelectFreeTierEnabled = false;
  bool _landingPageEnabled = false;
  bool _maintenanceEnabled = false;
  int _maintenanceDay = 0;
  bool _maintenanceBanner = true;
  bool _exportBeforePurge = false;

  bool _isLoading = true;
  bool _isSaving = false;
  bool _loadFailed = false;
  Object? _saveError;

  /// Values as last loaded or saved; dirty tracking compares against it.
  Map<String, dynamic>? _saved;

  List<TextEditingController> get _textControllers => [
    _defaultCurrencyController,
    _defaultTimezoneController,
    _maxCollectionsController,
    _maxMembersController,
    _storageLimitController,
    _graceHoursController,
    _maintenanceTimeController,
    _retentionDaysController,
  ];

  @override
  void initState() {
    super.initState();
    for (final c in _textControllers) {
      c.addListener(_onEdited);
    }
    _load();
  }

  @override
  void dispose() {
    for (final c in _textControllers) {
      c.dispose();
    }
    super.dispose();
  }

  void _onEdited() {
    if (mounted && _saved != null) setState(() {});
  }

  /// The body sent on save; also the dirty-tracking snapshot. Numeric fields
  /// that do not parse yet are kept as text so they still count as edits.
  Map<String, dynamic> _current() {
    Object number(TextEditingController c) =>
        int.tryParse(c.text.trim()) ?? c.text.trim();
    return {
      'registrationEnabled': _registrationEnabled,
      'inviteOnly': _inviteOnly,
      'require2fa': _requireTwoFactor,
      'defaultCurrency': _defaultCurrencyController.text.trim(),
      'defaultTimezone': _defaultTimezoneController.text.trim(),
      'maxCollectionsPerUser': number(_maxCollectionsController),
      'maxMembersPerCollection': number(_maxMembersController),
      'defaultStorageLimit': number(_storageLimitController),
      'subscriptionsEnabled': _subscriptionsEnabled,
      'subscriptionGracePeriodHours': number(_graceHoursController),
      'ownerRoleManagementEnabled': _ownerRoleManagementEnabled,
      'selfSelectFreeTierEnabled': _selfSelectFreeTierEnabled,
      'landingPageEnabled': _landingPageEnabled,
      'maintenanceWindowEnabled': _maintenanceEnabled,
      'maintenanceDayOfWeek': _maintenanceDay,
      'maintenanceTimeUtc': _maintenanceTimeController.text.trim(),
      'maintenanceShowBanner': _maintenanceBanner,
      'securityEventRetentionDays': number(_retentionDaysController),
      'securityEventExportBeforePurge': _exportBeforePurge,
    };
  }

  bool get _dirty => _saved != null && !mapEquals(_saved, _current());

  void _apply(Map<String, dynamic> data) {
    String intText(String key) => (data[key] as num?)?.toInt().toString() ?? '';
    _registrationEnabled = data['registrationEnabled'] as bool? ?? true;
    _inviteOnly = data['inviteOnly'] as bool? ?? false;
    _requireTwoFactor = data['require2fa'] as bool? ?? false;
    _defaultCurrencyController.text = data['defaultCurrency'] as String? ?? '';
    _defaultTimezoneController.text = data['defaultTimezone'] as String? ?? '';
    _maxCollectionsController.text = intText('maxCollectionsPerUser');
    _maxMembersController.text = intText('maxMembersPerCollection');
    _storageLimitController.text = intText('defaultStorageLimit');
    _subscriptionsEnabled = data['subscriptionsEnabled'] as bool? ?? false;
    _graceHoursController.text = intText('subscriptionGracePeriodHours');
    _ownerRoleManagementEnabled =
        data['ownerRoleManagementEnabled'] as bool? ?? false;
    _selfSelectFreeTierEnabled =
        data['selfSelectFreeTierEnabled'] as bool? ?? false;
    _landingPageEnabled = data['landingPageEnabled'] as bool? ?? false;
    _maintenanceEnabled = data['maintenanceWindowEnabled'] as bool? ?? false;
    _maintenanceDay = ((data['maintenanceDayOfWeek'] as num?)?.toInt() ?? 0)
        .clamp(0, 6);
    _maintenanceTimeController.text =
        data['maintenanceTimeUtc'] as String? ?? '02:00';
    _maintenanceBanner = data['maintenanceShowBanner'] as bool? ?? true;
    _retentionDaysController.text = intText('securityEventRetentionDays');
    _exportBeforePurge =
        data['securityEventExportBeforePurge'] as bool? ?? false;
    _saved = _current();
  }

  Future<void> _load() async {
    if (_saved != null || _loadFailed) {
      setState(() {
        _isLoading = _saved == null;
        _loadFailed = false;
        _saveError = null;
      });
    }
    try {
      final data = await ref
          .read(adminRepositoryProvider)
          .fetchInstanceSettings();
      if (!mounted) return;
      _apply(data);
      setState(() => _isLoading = false);
    } catch (error, stackTrace) {
      printError(
        error,
        stackTrace,
        '[AdminInstanceSettingsScreen] load failed',
      );
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        if (_saved == null) {
          _loadFailed = true;
        } else {
          _saveError = error;
        }
      });
    }
  }

  Future<void> _refresh() async {
    if (_dirty && !await confirmAdminDiscard(context)) return;
    if (mounted) await _load();
  }

  Future<void> _save() async {
    final formState = _formKey.currentState;
    if (_isSaving || formState == null || !formState.validate()) return;
    final l10n = AppLocalizations.of(context)!;
    FocusScope.of(context).unfocus();
    setState(() {
      _isSaving = true;
      _saveError = null;
    });
    final body = _current();
    try {
      await ref.read(adminRepositoryProvider).updateInstanceSettings(body);
      if (!mounted) return;
      setState(() => _saved = body);
      showAdminSnack(context, l10n.adminInstanceSettingsSaved);
    } catch (error, stackTrace) {
      printError(
        error,
        stackTrace,
        '[AdminInstanceSettingsScreen] save failed',
      );
      if (mounted) setState(() => _saveError = error);
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  void _discard() {
    final saved = _saved;
    if (saved == null) return;
    _apply(saved);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final ready = !_isLoading && !_loadFailed;

    // The gate covers the save bar too, so nothing is editable while locked.
    return AdminUnsavedGuard(
      dirty: _dirty,
      child: BiometricGate(
        localAuth: widget.localAuth,
        child: Scaffold(
          // appBar: widget.showAppBar ? _buildAppBar(context) : null,
          bottomNavigationBar: ready
              ? AdminSaveBar(
                  dirty: _dirty,
                  saving: _isSaving,
                  onSave: _save,
                  onDiscard: _discard,
                )
              : null,
          body: AdminSectionBody(
            title: l10n.adminInstanceSettingsTitle,
            subtitle: l10n.adminInstanceSettingsSubtitle,
            maxWidth: 720,
            errorMessage: _saveError == null
                ? null
                : adminErrorText(
                    l10n,
                    _saveError,
                    l10n.adminInstanceSettingsSaveError,
                  ),
            retryLabel: l10n.retry,
            onRetry: _dirty ? _save : _load,
            onRefresh: ready ? _refresh : null,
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
      ),
    );
  }

  Widget _buildForm(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    const gap = SizedBox(height: HoomiOneUi.internalPadding);

    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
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
                  onChanged: (v) => setState(() => _registrationEnabled = v),
                ),
                _switch(
                  divider: true,
                  title: l10n.adminInviteOnly,
                  value: _inviteOnly,
                  onChanged: (v) => setState(() => _inviteOnly = v),
                ),
                _switch(
                  divider: true,
                  title: l10n.adminRequireTwoFactor,
                  value: _requireTwoFactor,
                  onChanged: (v) => setState(() => _requireTwoFactor = v),
                ),
              ],
            ),
          ),
          const SizedBox(height: HoomiOneUi.sectionSpacing),
          HoomiOneUiFormSection(
            title: l10n.adminInstanceLocalizationSection,
            description: l10n.adminInstanceLocalizationDescription,
            child: _ResponsivePair(
              first: TextFormField(
                controller: _defaultCurrencyController,
                enabled: !_isSaving,
                decoration: InputDecoration(
                  labelText: l10n.adminDefaultCurrency,
                  hintText: l10n.adminDefaultCurrencyHint,
                ),
                autocorrect: false,
                textInputAction: TextInputAction.next,
                validator: (v) => _required(v, l10n),
              ),
              second: TextFormField(
                controller: _defaultTimezoneController,
                enabled: !_isSaving,
                decoration: InputDecoration(
                  labelText: l10n.adminDefaultTimezone,
                  hintText: l10n.adminDefaultTimezoneHint,
                ),
                autocorrect: false,
                textInputAction: TextInputAction.next,
                validator: (v) => _required(v, l10n),
              ),
            ),
          ),
          const SizedBox(height: HoomiOneUi.sectionSpacing),
          HoomiOneUiFormSection(
            title: l10n.adminInstanceLimitsSection,
            description: l10n.adminInstanceLimitsDescription,
            child: Column(
              children: [
                _ResponsivePair(
                  first: _integerField(
                    controller: _maxCollectionsController,
                    label: l10n.adminMaxCollectionsPerUser,
                    l10n: l10n,
                  ),
                  second: _integerField(
                    controller: _maxMembersController,
                    label: l10n.adminMaxMembersPerCollection,
                    l10n: l10n,
                  ),
                ),
                gap,
                _integerField(
                  controller: _storageLimitController,
                  label: l10n.adminStorageLimit,
                  helper: l10n.adminStorageLimitHelper,
                  l10n: l10n,
                ),
              ],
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
                  onChanged: (v) => setState(() => _subscriptionsEnabled = v),
                ),
                _switch(
                  divider: true,
                  title: l10n.adminSelfSelectFreeTier,
                  value: _selfSelectFreeTierEnabled,
                  onChanged: (v) =>
                      setState(() => _selfSelectFreeTierEnabled = v),
                ),
                gap,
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
                  onChanged: (v) =>
                      setState(() => _ownerRoleManagementEnabled = v),
                ),
                _switch(
                  divider: true,
                  title: l10n.adminLandingPageEnabled,
                  value: _landingPageEnabled,
                  onChanged: (v) => setState(() => _landingPageEnabled = v),
                ),
              ],
            ),
          ),
          const SizedBox(height: HoomiOneUi.sectionSpacing),
          HoomiOneUiFormSection(
            title: l10n.adminInstanceMaintenanceSection,
            description: l10n.adminInstanceMaintenanceDescription,
            child: Column(
              children: [
                _switch(
                  title: l10n.adminMaintenanceEnabled,
                  value: _maintenanceEnabled,
                  onChanged: (v) => setState(() => _maintenanceEnabled = v),
                ),
                if (_maintenanceEnabled) ...[
                  gap,
                  _ResponsivePair(
                    first: DropdownButtonFormField<int>(
                      initialValue: _maintenanceDay,
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: l10n.adminMaintenanceDay,
                      ),
                      items: [
                        for (var d = 0; d < 7; d++)
                          DropdownMenuItem(
                            value: d,
                            child: Text(
                              // 2023-01-01 was a Sunday (backend day 0).
                              DateFormat.EEEE(
                                l10n.localeName,
                              ).format(DateTime.utc(2023, 1, 1 + d)),
                            ),
                          ),
                      ],
                      onChanged: _isSaving
                          ? null
                          : (v) => setState(
                              () => _maintenanceDay = v ?? _maintenanceDay,
                            ),
                    ),
                    second: TextFormField(
                      controller: _maintenanceTimeController,
                      enabled: !_isSaving,
                      decoration: InputDecoration(
                        labelText: l10n.adminMaintenanceTime,
                        hintText: '02:00',
                      ),
                      keyboardType: TextInputType.datetime,
                      textDirection: TextDirection.ltr,
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9:]')),
                        LengthLimitingTextInputFormatter(5),
                      ],
                      validator: (v) => _timePattern.hasMatch(v?.trim() ?? '')
                          ? null
                          : l10n.adminMaintenanceTimeInvalid,
                    ),
                  ),
                  gap,
                  _switch(
                    title: l10n.adminMaintenanceBanner,
                    value: _maintenanceBanner,
                    onChanged: (v) => setState(() => _maintenanceBanner = v),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: HoomiOneUi.sectionSpacing),
          HoomiOneUiFormSection(
            title: l10n.adminInstanceSecuritySection,
            description: l10n.adminInstanceSecurityDescription,
            child: Column(
              children: [
                _integerField(
                  controller: _retentionDaysController,
                  label: l10n.adminSecurityRetentionDays,
                  l10n: l10n,
                  min: 1,
                ),
                gap,
                _switch(
                  title: l10n.adminSecurityExportBeforePurge,
                  value: _exportBeforePurge,
                  onChanged: (v) => setState(() => _exportBeforePurge = v),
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
    bool divider = false,
  }) {
    return AdminToggleRow(
      title: title,
      value: value,
      divider: divider,
      onChanged: _isSaving ? null : onChanged,
    );
  }

  Widget _integerField({
    required TextEditingController controller,
    required String label,
    required AppLocalizations l10n,
    String? helper,
    int min = 0,
  }) {
    return TextFormField(
      controller: controller,
      enabled: !_isSaving,
      decoration: InputDecoration(
        labelText: label,
        helperText: helper,
        helperMaxLines: 2,
      ),
      keyboardType: TextInputType.number,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(9),
      ],
      textInputAction: TextInputAction.next,
      validator: (value) {
        final parsed = int.tryParse(value?.trim() ?? '');
        if (parsed == null || parsed < min) {
          return min > 0
              ? l10n.adminPositiveIntegerError
              : l10n.nonNegativeIntegerError;
        }
        return null;
      },
    );
  }

  String? _required(String? value, AppLocalizations l10n) {
    return value == null || value.trim().isEmpty
        ? l10n.requiredFieldError
        : null;
  }
}

/// Two fields side by side when there is room, stacked otherwise.
class _ResponsivePair extends StatelessWidget {
  const _ResponsivePair({required this.first, required this.second});

  final Widget first;
  final Widget second;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 520 || HoomiOneUi.isLargeText(context)) {
          return Column(
            children: [
              first,
              const SizedBox(height: HoomiOneUi.internalPadding),
              second,
            ],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: first),
            const SizedBox(width: HoomiOneUi.internalPadding),
            Expanded(child: second),
          ],
        );
      },
    );
  }
}
