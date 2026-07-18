import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/loading_view.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/admin_support_links_controller.dart';
import '../models/admin_models.dart';

/// Admin screen to manage Help Links (docs/bug/feature URLs) and
/// Support Links (dynamic label/url/icon entries). Requirement: ADMIN-01.
class AdminSupportLinksScreen extends ConsumerStatefulWidget {
  const AdminSupportLinksScreen({super.key});

  @override
  ConsumerState<AdminSupportLinksScreen> createState() =>
      _AdminSupportLinksScreenState();
}

class _AdminSupportLinksScreenState
    extends ConsumerState<AdminSupportLinksScreen> {
  late TextEditingController _docsCtrl;
  late TextEditingController _bugCtrl;
  late TextEditingController _featureCtrl;

  // Controllers for support link rows — rebuilt when list length changes.
  final List<TextEditingController> _labelCtrls = [];
  final List<TextEditingController> _urlCtrls = [];

  @override
  void initState() {
    super.initState();
    _docsCtrl = TextEditingController();
    _bugCtrl = TextEditingController();
    _featureCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _docsCtrl.dispose();
    _bugCtrl.dispose();
    _featureCtrl.dispose();
    for (final c in _labelCtrls) {
      c.dispose();
    }
    for (final c in _urlCtrls) {
      c.dispose();
    }
    super.dispose();
  }

  void _syncHelpLinksControllers(AdminSupportLinksState state) {
    if (_docsCtrl.text.isEmpty && state.docsUrl.isNotEmpty) {
      _docsCtrl.text = state.docsUrl;
    }
    if (_bugCtrl.text.isEmpty && state.bugUrl.isNotEmpty) {
      _bugCtrl.text = state.bugUrl;
    }
    if (_featureCtrl.text.isEmpty && state.featureUrl.isNotEmpty) {
      _featureCtrl.text = state.featureUrl;
    }
  }

  void _syncSupportLinkControllers(List<SupportLink> links) {
    // Grow/shrink label & url controller lists to match link count.
    while (_labelCtrls.length < links.length) {
      _labelCtrls.add(TextEditingController());
      _urlCtrls.add(TextEditingController());
    }
    while (_labelCtrls.length > links.length) {
      _labelCtrls.removeLast().dispose();
      _urlCtrls.removeLast().dispose();
    }
    for (var i = 0; i < links.length; i++) {
      if (_labelCtrls[i].text != links[i].label) {
        _labelCtrls[i].text = links[i].label;
      }
      if (_urlCtrls[i].text != links[i].url) {
        _urlCtrls[i].text = links[i].url;
      }
    }
  }

  static const Map<String, String> _iconOptions = {
    'coffee': '☕ Coffee',
    'heart': '❤️ Heart',
    'star': '⭐ Star',
    'github': '🐙 GitHub',
    'paypal': '💳 PayPal',
    'link': '🔗 Link',
  };

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(adminSupportLinksControllerProvider);
    final controller = ref.read(adminSupportLinksControllerProvider.notifier);

    // Populate help-links text fields when data first arrives.
    ref.listen(adminSupportLinksControllerProvider, (prev, next) {
      _syncHelpLinksControllers(next);
    });

    // Sync on initial build too.
    _syncHelpLinksControllers(state);
    _syncSupportLinkControllers(state.supportLinks);

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            if (state.sectionError != null)
              AuthErrorBanner(message: state.sectionError!),
            Expanded(
              child: state.isLoading
                  ? const LoadingView()
                  : _buildForm(context, state, controller, theme, colorScheme),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildForm(
    BuildContext context,
    AdminSupportLinksState state,
    AdminSupportLinksController controller,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.lg,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Section 1: Help Links ─────────────────────────────────────
            Text('Help Links', style: theme.textTheme.titleMedium),
            const SizedBox(height: HoomiSpacing.sm),
            TextFormField(
              controller: _docsCtrl,
              decoration: const InputDecoration(labelText: 'Documentation URL'),
              keyboardType: TextInputType.url,
              textInputAction: TextInputAction.next,
              onChanged: controller.setDocsUrl,
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextFormField(
              controller: _bugCtrl,
              decoration: const InputDecoration(labelText: 'Report Bug URL'),
              keyboardType: TextInputType.url,
              textInputAction: TextInputAction.next,
              onChanged: controller.setBugUrl,
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextFormField(
              controller: _featureCtrl,
              decoration: const InputDecoration(
                labelText: 'Request Feature URL',
              ),
              keyboardType: TextInputType.url,
              textInputAction: TextInputAction.done,
              onChanged: controller.setFeatureUrl,
            ),
            const SizedBox(height: HoomiSpacing.xl),

            // ── Section 2: Support Links ──────────────────────────────────
            Text('Support Links', style: theme.textTheme.titleMedium),
            const SizedBox(height: HoomiSpacing.sm),

            // Support link rows.
            for (var i = 0; i < state.supportLinks.length; i++)
              _buildSupportLinkRow(
                context,
                i,
                state.supportLinks[i],
                controller,
              ),

            TextButton.icon(
              icon: const Icon(Icons.add),
              label: const Text('+ Add Link'),
              onPressed: controller.addSupportLink,
            ),

            const SizedBox(height: HoomiSpacing.xl),

            // ── Save Changes ──────────────────────────────────────────────
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: (state.isLoading || state.isSaving)
                    ? null
                    : controller.save,
                child: state.isSaving
                    ? SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: colorScheme.onPrimary,
                        ),
                      )
                    : const Text('Save Changes'),
              ),
            ),
            const SizedBox(height: HoomiSpacing.lg),
          ],
        ),
      ),
    );
  }

  Widget _buildSupportLinkRow(
    BuildContext context,
    int index,
    SupportLink link,
    AdminSupportLinksController controller,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Label field.
          Expanded(
            child: TextFormField(
              controller: _labelCtrls[index],
              decoration: const InputDecoration(labelText: 'Label'),
              textInputAction: TextInputAction.next,
              onChanged: (v) =>
                  controller.updateSupportLink(index, link.copyWith(label: v)),
            ),
          ),
          const SizedBox(width: 8),
          // URL field.
          Expanded(
            child: TextFormField(
              controller: _urlCtrls[index],
              decoration: const InputDecoration(labelText: 'URL'),
              keyboardType: TextInputType.url,
              textInputAction: TextInputAction.done,
              onChanged: (v) =>
                  controller.updateSupportLink(index, link.copyWith(url: v)),
            ),
          ),
          const SizedBox(width: 8),
          // Icon dropdown.
          DropdownButton<String>(
            value: _iconOptions.containsKey(link.icon) ? link.icon : 'link',
            underline: const SizedBox(),
            items: _iconOptions.entries
                .map(
                  (e) => DropdownMenuItem(value: e.key, child: Text(e.value)),
                )
                .toList(),
            onChanged: (v) {
              if (v != null) {
                controller.updateSupportLink(index, link.copyWith(icon: v));
              }
            },
          ),
          // Remove button.
          IconButton(
            icon: const Icon(Icons.remove_circle_outline),
            onPressed: () => controller.removeSupportLink(index),
          ),
        ],
      ),
    );
  }
}
