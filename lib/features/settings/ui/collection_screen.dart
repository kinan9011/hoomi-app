import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/permissions/auth_user_permissions.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../core/widgets/settings_card.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/currencies/currency_picker_field.dart';
import '../../auth/auth_controller.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/collection_controller.dart';
import 'widgets/settings_error_text.dart';

class CollectionScreen extends ConsumerStatefulWidget {
  const CollectionScreen({super.key});

  @override
  ConsumerState<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends ConsumerState<CollectionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _warrantyDaysController = TextEditingController();
  String? _selectedCurrency;

  @override
  void initState() {
    super.initState();
    // ref.listen only fires on changes — seed immediately if provider already has data
    // (happens on 2nd+ visit when the non-autoDispose provider is still alive).
    final groupInfo = ref
        .read(collectionControllerProvider)
        .groupInfo
        .valueOrNull;
    if (groupInfo != null) {
      _seed(groupInfo.name, groupInfo.currency, groupInfo.warrantyAlertDays);
    }
  }

  /// The backend stores the currency lowercased; the picker lists codes
  /// uppercased.
  void _seed(String name, String currency, int warrantyDays) {
    _nameController.text = name;
    _warrantyDaysController.text = warrantyDays.toString();
    _selectedCurrency = currency.isEmpty ? null : currency.toUpperCase();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _warrantyDaysController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(collectionControllerProvider);

    ref.listen<CollectionState>(collectionControllerProvider, (prev, next) {
      if (prev?.groupInfo.valueOrNull == null &&
          next.groupInfo.valueOrNull != null) {
        final info = next.groupInfo.valueOrNull!;
        setState(() => _seed(info.name, info.currency, info.warrantyAlertDays));
      }
      if ((prev?.isSaving ?? false) &&
          !next.isSaving &&
          next.sectionError == null) {
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(l10n.collectionSaveSuccess)));
        }
      }
    });

    final canEdit =
        ref.watch(authControllerProvider).user?.can('settings:edit') ?? false;

    return ResponsiveScaffold(
      appBar: AppBar(
        title: Text(l10n.collectionSettingsTitle),
        actions: [
          if (canEdit && state.groupInfo.hasValue)
            Padding(
              padding: const EdgeInsetsDirectional.only(end: HoomiSpacing.sm),
              child: state.isSaving
                  ? const Padding(
                      padding: EdgeInsets.all(HoomiSpacing.sm),
                      child: SizedBox.square(
                        dimension: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    )
                  : TextButton(
                      onPressed: _onSave,
                      child: Text(l10n.collectionSaveButton),
                    ),
            ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await ref.read(collectionControllerProvider.notifier).load();
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (state.sectionError != null) ...[
                AuthErrorBanner(
                  message: settingsErrorText(l10n, state.sectionError),
                ),
                const SizedBox(height: HoomiSpacing.md),
              ],
              if (!canEdit && state.groupInfo.hasValue) ...[
                Text(
                  l10n.collectionReadOnlyHint,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
              ],
              state.groupInfo.when(
                loading: () => const LinearProgressIndicator(),
                error: (error, _) => ErrorView(
                  message: settingsErrorText(
                    l10n,
                    error,
                    fallback: l10n.collectionLoadError,
                  ),
                  onRetry: () =>
                      ref.read(collectionControllerProvider.notifier).load(),
                ),
                data: (_) => _buildForm(enabled: canEdit),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildForm({required bool enabled}) {
    final l10n = AppLocalizations.of(context)!;
    return SettingsCard(
      children: [
        Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _nameController,
                  enabled: enabled,
                  maxLength: 255,
                  decoration: InputDecoration(
                    labelText: l10n.collectionNameLabel,
                    border: const OutlineInputBorder(),
                  ),
                  textInputAction: TextInputAction.next,
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? l10n.collectionNameRequired
                      : null,
                ),
                const SizedBox(height: HoomiSpacing.md),
                IgnorePointer(
                  ignoring: !enabled,
                  child: CurrencyPickerField(
                    value: _selectedCurrency,
                    onChanged: (v) => setState(() => _selectedCurrency = v),
                    decoration: InputDecoration(
                      labelText: l10n.collectionCurrencyLabel,
                      border: const OutlineInputBorder(),
                      enabled: enabled,
                    ),
                    validator: (v) =>
                        v == null ? l10n.collectionCurrencyRequired : null,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _warrantyDaysController,
                  enabled: enabled,
                  decoration: InputDecoration(
                    labelText: l10n.warrantyAlertDaysLabel,
                    helperText: l10n.collectionWarrantyDaysHelp,
                    helperMaxLines: 3,
                    suffixText: l10n.days,
                    border: const OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  textInputAction: TextInputAction.done,
                  validator: (v) {
                    final n = int.tryParse(v ?? '');
                    if (n == null || n < 0 || n > 365) {
                      return l10n.collectionWarrantyDaysRange;
                    }
                    return null;
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _onSave() {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;
    ref
        .read(collectionControllerProvider.notifier)
        .save(
          name: _nameController.text.trim(),
          currency: _selectedCurrency!,
          warrantyAlertDays: int.parse(_warrantyDaysController.text),
        );
  }
}
