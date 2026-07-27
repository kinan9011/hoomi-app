import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../core/widgets/settings_card.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/collection_controller.dart';

class CollectionScreen extends ConsumerStatefulWidget {
  const CollectionScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  ConsumerState<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends ConsumerState<CollectionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _warrantyDaysController = TextEditingController();
  String? _selectedCurrency;

  static const _currencies = [
    ('USD', 'USD — US Dollar'),
    ('EUR', 'EUR — Euro'),
    ('GBP', 'GBP — British Pound'),
    ('AED', 'AED — UAE Dirham'),
    ('SAR', 'SAR — Saudi Riyal'),
    ('EGP', 'EGP — Egyptian Pound'),
    ('TRY', 'TRY — Turkish Lira'),
    ('INR', 'INR — Indian Rupee'),
    ('CNY', 'CNY — Chinese Yuan'),
    ('JPY', 'JPY — Japanese Yen'),
  ];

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
      _nameController.text = groupInfo.name;
      _warrantyDaysController.text = groupInfo.warrantyAlertDays.toString();
      _selectedCurrency = groupInfo.currency;
    }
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
        _nameController.text = info.name;
        _warrantyDaysController.text = info.warrantyAlertDays.toString();
        setState(() => _selectedCurrency = info.currency);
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

    return ResponsiveScaffold(
      // appBar: widget.showAppBar ? _buildAppBar(context) : null,
      appBar: AppBar(
        title: Text(l10n.collectionSettingsTitle),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: HoomiSpacing.sm),
            child: state.isSaving
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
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
              if (state.sectionError != null)
                AuthErrorBanner(message: state.sectionError!),
              state.groupInfo.when(
                loading: () => const LinearProgressIndicator(),
                error: (e, _) => AuthErrorBanner(message: e.toString()),
                data: (_) => _buildForm(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildForm() {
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
                  decoration: InputDecoration(
                    labelText: l10n.collectionNameLabel,
                    border: const OutlineInputBorder(),
                  ),
                  textInputAction: TextInputAction.next,
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Name is required.'
                      : null,
                ),
                const SizedBox(height: HoomiSpacing.md),
                DropdownButtonFormField<String>(
                  key: ValueKey(_selectedCurrency),
                  initialValue: _selectedCurrency,
                  decoration: InputDecoration(
                    labelText: l10n.collectionCurrencyLabel,
                    border: const OutlineInputBorder(),
                  ),
                  items: _currencies
                      .map(
                        (c) => DropdownMenuItem(value: c.$1, child: Text(c.$2)),
                      )
                      .toList(),
                  onChanged: (v) => setState(() => _selectedCurrency = v),
                  validator: (v) => v == null ? 'Select a currency.' : null,
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _warrantyDaysController,
                  decoration: InputDecoration(
                    labelText: l10n.warrantyAlertDaysLabel,
                    suffixText: l10n.days,
                    border: const OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  textInputAction: TextInputAction.done,
                  validator: (v) {
                    final n = int.tryParse(v ?? '');
                    if (n == null || n < 1 || n > 365) {
                      return 'Enter a value between 1 and 365.';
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
