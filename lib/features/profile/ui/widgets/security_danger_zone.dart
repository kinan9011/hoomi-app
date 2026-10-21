import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/profile_controller.dart';
import '../../data/security_controller.dart';
import 'reauth_dialog.dart';
import 'security_method_card.dart';

class SecurityDangerZone extends ConsumerWidget {
  const SecurityDangerZone({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final userEmail = ref.watch(
      profileControllerProvider.select(
        (state) => state.valueOrNull?.email ?? '',
      ),
    );
    final isDeleting = ref.watch(
      securityControllerProvider.select((state) => state.isDeleting),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(4, 26, 4, 12),
          child: Semantics(
            header: true,
            child: Text(
              l10n.securityDangerZone,
              style: hText(
                context,
                19,
                weight: FontWeight.w800,
                color: g.danger.fg,
              ),
            ),
          ),
        ),
        GlassList(
          children: [
            HRow(
              leading: const ProfileIconSquare(
                Icons.delete_forever,
                danger: true,
              ),
              title: Text(
                l10n.securityDeleteAccount,
                style: hText(
                  context,
                  16,
                  weight: FontWeight.w700,
                  color: g.danger.fg,
                ),
              ),
              subtitle: Text(l10n.securityDeleteAccountBody),
              onTap: isDeleting || userEmail.isEmpty
                  ? null
                  : () => showGlassSheet<void>(
                      context,
                      title: l10n.securityDeleteAccountTitle,
                      builder: (_) => _DeleteAccountSheet(userEmail: userEmail),
                    ),
            ),
          ],
        ),
      ],
    );
  }
}

class _DeleteAccountSheet extends ConsumerStatefulWidget {
  const _DeleteAccountSheet({required this.userEmail});

  final String userEmail;

  @override
  ConsumerState<_DeleteAccountSheet> createState() =>
      _DeleteAccountSheetState();
}

class _DeleteAccountSheetState extends ConsumerState<_DeleteAccountSheet> {
  final _emailController = TextEditingController();
  bool _showError = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _deleteAccount() async {
    setState(() => _showError = false);
    final notifier = ref.read(securityControllerProvider.notifier);
    final ok = await withReauth(
      context,
      (reauth) => notifier.deleteAccount(reauth: reauth),
    );
    if (!mounted || ok == null) return; // cancelled at the password prompt
    if (ok) {
      Navigator.of(context).pop();
    } else {
      setState(() => _showError = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final isDeleting = ref.watch(
      securityControllerProvider.select((state) => state.isDeleting),
    );
    final emailMatches =
        _emailController.text.trim().toLowerCase() ==
        widget.userEmail.trim().toLowerCase();

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.securityDeleteAccountBody,
          style: hText(context, 14.5, color: g.inkSoft),
        ),
        const SizedBox(height: HoomiSpacing.lg),
        Text(
          l10n.securityDeleteAccountConfirmLabel,
          style: hText(context, 14.5, weight: FontWeight.w800),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        TextField(
          controller: _emailController,
          enabled: !isDeleting,
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.email],
          decoration: InputDecoration(
            labelText: l10n.securityDeleteAccountEmailLabel,
            hintText: l10n.securityDeleteAccountConfirmHint,
          ),
          onChanged: (_) => setState(() {}),
          onSubmitted: (_) {
            if (emailMatches && !isDeleting) _deleteAccount();
          },
        ),
        if (_showError) ...[
          const SizedBox(height: HoomiSpacing.md),
          Semantics(
            liveRegion: true,
            child: Row(
              children: [
                Icon(Icons.error_outline_rounded, size: 18, color: g.danger.fg),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.securityDeleteAccountError,
                    style: hText(
                      context,
                      13.5,
                      weight: FontWeight.w700,
                      color: g.danger.fg,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: HoomiSpacing.lg),
        // Stacked full-width actions: long translations stay readable.
        HButton.danger(
          icon: Icons.delete_forever,
          label: l10n.securityDeleteAccountConfirm,
          full: true,
          loading: isDeleting,
          onPressed: emailMatches && !isDeleting ? _deleteAccount : null,
        ),
        const SizedBox(height: HoomiSpacing.sm),
        HButton.glass(
          label: l10n.cancel,
          full: true,
          onPressed: isDeleting ? null : () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}
