import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/auth/passkeys.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../auth/data/social_login.dart';
import '../../data/security_controller.dart';
import '../../models/security_models.dart';
import 'reauth_dialog.dart';
import 'security_method_card.dart';
import 'security_totp_section.dart';

/// Passkeys: add (platform WebAuthn ceremony), rename and remove (PR5).
/// Loading/error states are shown once by the authenticator section.
class SecurityWebAuthnSection extends ConsumerStatefulWidget {
  const SecurityWebAuthnSection({super.key});

  @override
  ConsumerState<SecurityWebAuthnSection> createState() =>
      _SecurityWebAuthnSectionState();
}

class _SecurityWebAuthnSectionState
    extends ConsumerState<SecurityWebAuthnSection> {
  bool _adding = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final loaded = ref.watch(
      securityControllerProvider.select((state) => state.status.hasValue),
    );
    final count = ref.watch(
      securityControllerProvider.select(
        (state) => state.status.valueOrNull?.webauthnCount ?? 0,
      ),
    );
    final passkeys = ref.watch(
      securityControllerProvider.select((state) => state.passkeys),
    );
    final canAdd = passkeysSupportedPlatform;
    if (!loaded || (count == 0 && passkeys.isEmpty && !canAdd)) {
      return const SizedBox.shrink();
    }

    final registered = passkeys.isEmpty ? count : passkeys.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SecurityMethodCard(
          icon: Icons.fingerprint,
          title: l10n.securityPasskeyTitle,
          children: [
            SecurityStatusPill(
              label: registered == 0
                  ? l10n.securityStatusOff
                  : l10n.securityStatusOn,
              tone: registered == 0 ? HTone.warn : HTone.ok,
              icon: registered == 0
                  ? Icons.shield_outlined
                  : Icons.check_circle_outline_rounded,
            ),
            SecurityMethodBody(
              count == 0 && passkeys.isEmpty
                  ? l10n.profilePasskeyNone
                  : l10n.securityPasskeysRegistered(registered),
            ),
            if (!canAdd) ...[
              const SizedBox(height: HoomiSpacing.sm),
              SecurityMethodBody(l10n.profilePasskeyAddOnWeb),
            ],
          ],
        ),
        if (passkeys.isNotEmpty) ...[
          const SizedBox(height: HoomiSpacing.md),
          GlassList(
            children: [
              for (final (i, passkey) in passkeys.indexed)
                _PasskeyTile(
                  key: ValueKey(passkey.id),
                  passkey: passkey,
                  divider: i > 0,
                ),
            ],
          ),
        ],
        if (canAdd) ...[
          const SizedBox(height: HoomiSpacing.md),
          HButton.tonal(
            key: const Key('security.passkey.add'),
            icon: Icons.add_rounded,
            label: l10n.profilePasskeyAdd,
            full: true,
            loading: _adding,
            onPressed: _adding ? null : _add,
          ),
        ],
      ],
    );
  }

  Future<void> _add() async {
    final l10n = AppLocalizations.of(context)!;
    final notifier = ref.read(securityControllerProvider.notifier);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _adding = true);
    try {
      final result = await withReauth(
        context,
        (reauth) =>
            notifier.addPasskey(name: hoomiDeviceLabel(), reauth: reauth),
      );
      if (result == null || !mounted) return;
      final (outcome, codes) = result;
      final message = switch (outcome) {
        PasskeyAddOutcome.added => l10n.profilePasskeyAdded,
        PasskeyAddOutcome.cancelled => null,
        PasskeyAddOutcome.alreadyAdded => l10n.profilePasskeyAlreadyAdded,
        PasskeyAddOutcome.unavailable => l10n.authPasskeyUnavailable,
        PasskeyAddOutcome.failed => l10n.profilePasskeyAddFailed,
      };
      if (message != null) {
        messenger.showSnackBar(SnackBar(content: Text(message)));
      }
      if (codes.isNotEmpty && mounted) {
        await showRecoveryCodesSheet(context, codes);
      }
    } finally {
      if (mounted) setState(() => _adding = false);
    }
  }
}

enum _PasskeyAction { rename, remove }

class _PasskeyTile extends ConsumerWidget {
  const _PasskeyTile({super.key, required this.passkey, this.divider = false});

  final WebAuthnCredential passkey;
  final bool divider;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final date = DateFormat.yMMMd(
      Localizations.localeOf(context).toLanguageTag(),
    );
    final lastUsed = passkey.lastUsedAt;
    return HRow(
      divider: divider,
      leading: const ProfileIconSquare(Icons.key_outlined),
      title: Text(
        passkey.name.trim().isEmpty ? l10n.profilePasskeyUnnamed : passkey.name,
      ),
      subtitle: Text(
        lastUsed != null
            ? l10n.profilePasskeyLastUsed(date.format(lastUsed.toLocal()))
            : l10n.profilePasskeyAddedOn(
                date.format(passkey.createdAt.toLocal()),
              ),
      ),
      trailing: PopupMenuButton<_PasskeyAction>(
        tooltip: MaterialLocalizations.of(context).showMenuTooltip,
        iconColor: context.glass.inkMuted,
        onSelected: (action) => switch (action) {
          _PasskeyAction.rename => _rename(context, ref, l10n),
          _PasskeyAction.remove => _remove(context, ref, l10n),
        },
        itemBuilder: (_) => [
          PopupMenuItem(
            value: _PasskeyAction.rename,
            child: Text(l10n.profilePasskeyRename),
          ),
          PopupMenuItem(
            value: _PasskeyAction.remove,
            child: Text(l10n.profilePasskeyRemove),
          ),
        ],
      ),
    );
  }

  Future<void> _rename(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) async {
    final controller = TextEditingController(text: passkey.name);
    final name = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.profilePasskeyRenameTitle),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLength: 64,
          decoration: InputDecoration(labelText: l10n.profilePasskeyNameLabel),
          onSubmitted: (value) => Navigator.of(dialogContext).pop(value),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(controller.text),
            child: Text(l10n.commonSave),
          ),
        ],
      ),
    );
    controller.dispose();
    final trimmed = name?.trim() ?? '';
    if (trimmed.isEmpty || trimmed == passkey.name || !context.mounted) return;
    final ok = await ref
        .read(securityControllerProvider.notifier)
        .renamePasskey(passkey.id, trimmed);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          ok ? l10n.profilePasskeyRenamed : l10n.securityActionError,
        ),
      ),
    );
  }

  Future<void> _remove(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) {
    final notifier = ref.read(securityControllerProvider.notifier);
    final messenger = ScaffoldMessenger.of(context);
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.fingerprint,
        title: l10n.profilePasskeyRemoveTitle,
        description: l10n.profilePasskeyRemoveBody,
        destructiveLabel: l10n.profilePasskeyRemove,
        keepLabel: l10n.cancel,
        onConfirm: () async {
          final ok = await withReauth(
            context,
            (reauth) => notifier.deletePasskey(passkey.id, reauth: reauth),
          );
          if (ok == null) return; // cancelled at the password prompt
          messenger.showSnackBar(
            SnackBar(
              content: Text(
                ok ? l10n.profilePasskeyRemoved : l10n.securityActionError,
              ),
            ),
          );
        },
      ),
    );
  }
}
