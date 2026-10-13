import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../core/widgets/inline_error_banner.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../core/widgets/settings_card.dart';
import '../../../../core/widgets/settings_tile.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/auth_link_flow.dart';
import '../../data/security_controller.dart';
import '../../models/security_models.dart';

class SecurityAuthLinksSection extends ConsumerStatefulWidget {
  const SecurityAuthLinksSection({super.key});

  @override
  ConsumerState<SecurityAuthLinksSection> createState() =>
      _SecurityAuthLinksSectionState();
}

class _SecurityAuthLinksSectionState
    extends ConsumerState<SecurityAuthLinksSection> {
  String? _unlinkingId;

  bool _starting = false;

  /// Lists the providers the user can still link, then opens the chosen one
  /// in the browser. The result arrives via `hoomi://auth/linked` (PR6).
  Future<void> _pickProvider(
    AppLocalizations l10n,
    List<AvailableAuthProvider> providers,
  ) async {
    final slug = await showModalBottomSheet<String>(
      context: context,
      useSafeArea: true,
      builder: (sheetContext) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            ListTile(
              title: Text(
                l10n.profileLinkAccountPick,
                style: HoomiOneUi.title(sheetContext),
              ),
            ),
            for (final provider in providers)
              ListTile(
                key: ValueKey('link.${provider.slug}'),
                leading: const Icon(Icons.link),
                title: Text(
                  provider.displayName.isEmpty
                      ? _providerName(provider.slug)
                      : provider.displayName,
                ),
                onTap: () => Navigator.of(sheetContext).pop(provider.slug),
              ),
          ],
        ),
      ),
    );
    if (slug == null || !mounted) return;
    setState(() => _starting = true);
    final opened = await ref.read(authLinkFlowProvider.notifier).begin(slug);
    if (!mounted) return;
    setState(() => _starting = false);
    if (!opened) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.profileLinkOpenFailed)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(securityControllerProvider);

    // The browser hands the link result back through the app's deep link.
    ref.listen<AuthLinkOutcome?>(authLinkFlowProvider, (_, outcome) {
      if (outcome == null) return;
      ref.read(authLinkFlowProvider.notifier).consume();
      if (outcome == AuthLinkOutcome.linked) {
        ref.read(securityControllerProvider.notifier).load();
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(switch (outcome) {
            AuthLinkOutcome.linked => l10n.profileLinkSuccess,
            AuthLinkOutcome.alreadyLinked => l10n.profileLinkAlreadyLinked,
            AuthLinkOutcome.failed => l10n.profileLinkFailed,
          }),
        ),
      );
    });

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.securityLinkedAccountsSection,
          style: HoomiOneUi.title(
            context,
          )?.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        state.authLinks.when(
          loading: () => const Padding(
            padding: EdgeInsets.all(HoomiSpacing.lg),
            child: LoadingView(),
          ),
          error: (_, _) => HoomiInlineErrorBanner(
            message: l10n.securityLoadError,
            retryLabel: l10n.securityLoadRetry,
            onRetry: () => ref.read(securityControllerProvider.notifier).load(),
          ),
          data: (links) => SettingsCard(
            children: [
              if (links.isEmpty)
                SettingsTile(
                  icon: Icons.link_off,
                  title: l10n.securityLinkedAccountsNone,
                )
              else
                ...links.map(
                  (link) => SettingsTile(
                    key: ValueKey(link.id),
                    icon: Icons.link,
                    title: link.displayName.isEmpty
                        ? _providerName(link.providerSlug)
                        : link.displayName,
                    subtitle: link.providerEmail,
                    trailing: IconButton(
                      icon: _unlinkingId == link.id
                          ? const SizedBox.square(
                              dimension: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.link_off),
                      tooltip: l10n.securityLinkedAccountsUnlink,
                      onPressed: _unlinkingId == null
                          ? () => _confirmUnlink(context, l10n, link.id)
                          : null,
                    ),
                  ),
                ),
              if (state.availableProviders.isNotEmpty)
                SettingsTile(
                  key: const Key('security.links.add'),
                  icon: Icons.add_link,
                  title: l10n.profileLinkAccount,
                  trailing: _starting
                      ? const SizedBox.square(
                          dimension: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : null,
                  onTap: _starting
                      ? null
                      : () => _pickProvider(l10n, state.availableProviders),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _confirmUnlink(
    BuildContext context,
    AppLocalizations l10n,
    String id,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.link_off,
        title: l10n.securityLinkedAccountsUnlinkTitle,
        description: l10n.securityLinkedAccountsUnlinkBody,
        destructiveLabel: l10n.securityLinkedAccountsUnlink,
        keepLabel: l10n.cancel,
        onConfirm: () async {
          if (_unlinkingId != null) return;
          setState(() => _unlinkingId = id);
          final ok = await ref
              .read(securityControllerProvider.notifier)
              .deleteAuthLink(id);
          if (!mounted) return;
          setState(() => _unlinkingId = null);
          ScaffoldMessenger.of(this.context).showSnackBar(
            SnackBar(
              content: Text(
                ok
                    ? l10n.securityLinkedAccountUnlinked
                    : l10n.securityActionError,
              ),
            ),
          );
        },
      ),
    );
  }
}

/// `google` → `Google`, `azure-ad` → `Azure Ad`. Fallback for when the
/// server sends no `displayName`.
String _providerName(String slug) => slug
    .split(RegExp(r'[-_\s]+'))
    .where((part) => part.isNotEmpty)
    .map((part) => part[0].toUpperCase() + part.substring(1))
    .join(' ');
