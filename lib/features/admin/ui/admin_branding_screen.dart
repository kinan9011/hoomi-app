import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/branding_controller.dart';
import '../models/admin_models.dart';

class AdminBrandingScreen extends ConsumerStatefulWidget {
  const AdminBrandingScreen({super.key});

  @override
  ConsumerState<AdminBrandingScreen> createState() =>
      _AdminBrandingScreenState();
}

class _AdminBrandingScreenState extends ConsumerState<AdminBrandingScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _appNameCtrl;
  late TextEditingController _supportUrlCtrl;
  late TextEditingController _privacyUrlCtrl;

  @override
  void initState() {
    super.initState();
    _appNameCtrl = TextEditingController();
    _supportUrlCtrl = TextEditingController();
    _privacyUrlCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _appNameCtrl.dispose();
    _supportUrlCtrl.dispose();
    _privacyUrlCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(brandingControllerProvider);

    // Populate controllers once data arrives (only when empty to avoid overwrite)
    ref.listen(brandingControllerProvider, (prev, next) {
      next.branding.whenData((s) {
        if (_appNameCtrl.text.isEmpty) _appNameCtrl.text = s.appName;
        if (_supportUrlCtrl.text.isEmpty) _supportUrlCtrl.text = s.supportUrl;
        if (_privacyUrlCtrl.text.isEmpty) _privacyUrlCtrl.text = s.privacyUrl;
      });
    });

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            if (state.sectionError != null)
              AuthErrorBanner(message: state.sectionError!),
            Expanded(
              child: state.branding.when(
                loading: () => const LoadingView(),
                error: (e, _) =>
                    Center(child: AuthErrorBanner(message: e.toString())),
                data: (settings) => _buildForm(context, state, settings),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildForm(
    BuildContext context,
    BrandingState state,
    BrandingSettings settings,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.lg,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // App Identity
              Text('App Identity', style: theme.textTheme.titleMedium),
              const SizedBox(height: HoomiSpacing.sm),
              TextFormField(
                controller: _appNameCtrl,
                decoration: InputDecoration(labelText: l10n.adminAppName),
                validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: HoomiSpacing.lg),

              // Support Links
              Text('Support Links', style: theme.textTheme.titleMedium),
              const SizedBox(height: HoomiSpacing.sm),
              TextFormField(
                controller: _supportUrlCtrl,
                decoration: InputDecoration(labelText: l10n.adminSupportUrl),
                keyboardType: TextInputType.url,
                textInputAction: TextInputAction.next,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return null;
                  final uri = Uri.tryParse(v.trim());
                  if (uri == null ||
                      (!uri.isScheme('http') && !uri.isScheme('https'))) {
                    return 'Must be a valid https:// URL';
                  }
                  return null;
                },
              ),
              const SizedBox(height: HoomiSpacing.md),
              TextFormField(
                controller: _privacyUrlCtrl,
                decoration: InputDecoration(labelText: l10n.adminPrivacyUrl),
                keyboardType: TextInputType.url,
                textInputAction: TextInputAction.done,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return null;
                  final uri = Uri.tryParse(v.trim());
                  if (uri == null ||
                      (!uri.isScheme('http') && !uri.isScheme('https'))) {
                    return 'Must be a valid https:// URL';
                  }
                  return null;
                },
              ),
              const SizedBox(height: HoomiSpacing.lg),

              // Logo
              Text('Logo', style: theme.textTheme.titleMedium),
              const SizedBox(height: HoomiSpacing.sm),
              _buildLogoSection(context, state, settings),
              const SizedBox(height: HoomiSpacing.xl),

              // Save button
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: state.isSubmitting ? null : () => _save(),
                  child: state.isSubmitting
                      ? SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: colorScheme.onPrimary,
                          ),
                        )
                      : Text(l10n.adminSaveChanges),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogoSection(
    BuildContext context,
    BrandingState state,
    BrandingSettings settings,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final hoomiColors = theme.extension<HoomiColors>();

    ImageProvider? backgroundImage;
    Widget? child;

    if (state.pendingLogoPath != null) {
      backgroundImage = FileImage(File(state.pendingLogoPath!));
    } else if (settings.logoUrl != null) {
      backgroundImage = NetworkImage(settings.logoUrl!);
    } else {
      child = Icon(
        Icons.image_outlined,
        size: 40,
        color: colorScheme.onSurfaceVariant,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: CircleAvatar(
            radius: 64,
            backgroundColor:
                hoomiColors?.surfaceVariant ??
                colorScheme.surfaceContainerHighest,
            backgroundImage: backgroundImage,
            child: backgroundImage == null ? child : null,
          ),
        ),
        const SizedBox(height: HoomiSpacing.md),
        Row(
          children: [
            OutlinedButton.icon(
              icon: const Icon(Icons.upload_outlined),
              label: Text(l10n.adminUploadLogo),
              onPressed: () => _pickLogo(),
            ),
            if (settings.logoUrl != null || state.pendingLogoPath != null) ...[
              const SizedBox(width: HoomiSpacing.sm),
              TextButton.icon(
                icon: const Icon(Icons.delete_outline),
                label: Text(l10n.adminDeleteLogo),
                style: TextButton.styleFrom(foregroundColor: colorScheme.error),
                onPressed: () =>
                    ref.read(brandingControllerProvider.notifier).deleteLogo(),
              ),
            ],
          ],
        ),
      ],
    );
  }

  Future<void> _pickLogo() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: false,
    );
    if (result != null && result.files.single.path != null) {
      ref
          .read(brandingControllerProvider.notifier)
          .pickLogo(result.files.single.path!);
    }
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    ref
        .read(brandingControllerProvider.notifier)
        .save(
          BrandingInput(
            appName: _appNameCtrl.text.trim(),
            supportUrl: _supportUrlCtrl.text.trim(),
            privacyUrl: _privacyUrlCtrl.text.trim(),
          ),
        );
  }
}
