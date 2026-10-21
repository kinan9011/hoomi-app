import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/inline_error_banner.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/auth_link_flow.dart';
import '../../data/security_controller.dart';
import '../../models/security_models.dart';
import 'security_method_card.dart';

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
    final slug = await showGlassSheet<String>(
      context,
      title: l10n.profileLinkAccountPick,
      builder: (sheetContext) => GlassList(
        children: [
          for (final (i, provider) in providers.indexed)
            HRow(
              key: ValueKey('link.${provider.slug}'),
              divider: i > 0,
              leading: const ProfileIconSquare(Icons.link),
              title: Text(
                provider.displayName.isEmpty
                    ? _providerName(provider.slug)
                    : provider.displayName,
              ),
              onTap: () => Navigator.of(sheetContext).pop(provider.slug),
            ),
        ],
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
        SecTitle(title: l10n.securityLinkedAccountsSection),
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
          data: (links) => GlassList(
            children: [
              if (links.isEmpty)
                HRow(
                  leading: const ProfileIconSquare(Icons.link_off),
                  title: Text(l10n.securityLinkedAccountsNone),
                )
              else
                for (final (i, link) in links.indexed)
                  HRow(
                    key: ValueKey(link.id),
                    divider: i > 0,
                    leading: const ProfileIconSquare(Icons.link),
                    title: Text(
                      link.displayName.isEmpty
                          ? _providerName(link.providerSlug)
                          : link.displayName,
                    ),
                    subtitle: link.providerEmail.isEmpty
                        ? null
                        : Text(link.providerEmail),
                    trailing: _unlinkingId == link.id
                        ? const SizedBox.square(
                            dimension: 44,
                            child: Center(child: _Spinner()),
                          )
                        : HIconButton(
                            icon: Icons.link_off,
                            label: l10n.securityLinkedAccountsUnlink,
                            size: 44,
                            onPressed: _unlinkingId == null
                                ? () => _confirmUnlink(context, l10n, link.id)
                                : null,
                          ),
                  ),
              if (state.availableProviders.isNotEmpty)
                HRow(
                  key: const Key('security.links.add'),
                  divider: true,
                  leading: const ProfileIconSquare(Icons.add_link),
                  title: Text(l10n.profileLinkAccount),
                  trailing: _starting
                      ? const _Spinner()
                      : Icon(
                          Icons.chevron_right_rounded,
                          color: context.glass.inkMuted,
                        ),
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

class _Spinner extends StatelessWidget {
  const _Spinner();

  @override
  Widget build(BuildContext context) => const SizedBox.square(
    dimension: 20,
    child: CircularProgressIndicator(strokeWidth: 2),
  );
}
