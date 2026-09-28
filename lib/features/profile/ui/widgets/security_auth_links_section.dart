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
import '../../data/security_controller.dart';

class SecurityAuthLinksSection extends ConsumerStatefulWidget {
  const SecurityAuthLinksSection({super.key});

  @override
  ConsumerState<SecurityAuthLinksSection> createState() =>
      _SecurityAuthLinksSectionState();
}

class _SecurityAuthLinksSectionState
    extends ConsumerState<SecurityAuthLinksSection> {
  String? _unlinkingId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(securityControllerProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.securityLinkedAccountsSection,
          style: HoomiOneUi.title(context)?.copyWith(
            fontWeight: FontWeight.w600,
          ),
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
            onRetry: () =>
                ref.read(securityControllerProvider.notifier).load(),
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
                    title: link.providerSlug,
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
          await ref
              .read(securityControllerProvider.notifier)
              .deleteAuthLink(id);
          if (mounted) setState(() => _unlinkingId = null);
        },
      ),
    );
  }
}
