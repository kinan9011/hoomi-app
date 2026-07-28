import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/inline_error_banner.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../core/widgets/settings_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/security_controller.dart';
import '../../models/security_models.dart';

class SecurityEventsSection extends ConsumerStatefulWidget {
  const SecurityEventsSection({super.key});

  @override
  ConsumerState<SecurityEventsSection> createState() =>
      _SecurityEventsSectionState();
}

class _SecurityEventsSectionState extends ConsumerState<SecurityEventsSection> {
  bool _loaded = false;

  void _onExpansionChanged(bool expanded) {
    if (!expanded || _loaded) return;
    _loaded = true;
    ref.read(securityControllerProvider.notifier).loadSecurityEvents();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final events = ref.watch(
      securityControllerProvider.select((state) => state.securityEvents),
    );

    return SettingsCard(
      children: [
        ExpansionTile(
          leading: const Icon(Icons.history_outlined),
          title: Text(
            l10n.securityRecentEvents,
            style: HoomiOneUi.mainList(context)?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          onExpansionChanged: _onExpansionChanged,
          children: [
            events.when(
              loading: () => const Padding(
                padding: EdgeInsets.all(HoomiSpacing.lg),
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (_, _) => Padding(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                child: HoomiInlineErrorBanner(
                  message: l10n.securityFailedToLoadEvents,
                  retryLabel: l10n.securityEventsRetry,
                  onRetry: () => ref
                      .read(securityControllerProvider.notifier)
                      .loadSecurityEvents(),
                ),
              ),
              data: (items) {
                if (!_loaded) return const SizedBox.shrink();
                if (items.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.all(HoomiSpacing.lg),
                    child: Column(
                      children: [
                        Icon(
                          Icons.shield_outlined,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: HoomiSpacing.sm),
                        Text(
                          l10n.securityNoRecentEvents,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                }
                return Column(
                  children: [
                    for (final event in items.take(5))
                      _EventTile(key: ValueKey(event.id), event: event),
                  ],
                );
              },
            ),
          ],
        ),
      ],
    );
  }
}

class _EventTile extends StatelessWidget {
  const _EventTile({super.key, required this.event});

  final SecurityEvent event;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final metadata = <String>[
      if (event.ipAddress.isNotEmpty) event.ipAddress,
      DateFormat.yMMMd(
        Localizations.localeOf(context).toLanguageTag(),
      ).add_jm().format(event.createdAt),
    ];

    return ListTile(
      contentPadding: const EdgeInsetsDirectional.symmetric(
        horizontal: HoomiSpacing.md,
      ),
      leading: const Icon(Icons.shield_outlined),
      title: Text(_eventLabel(event.eventType, l10n)),
      subtitle: Text(metadata.join(' · ')),
    );
  }

  String _eventLabel(String type, AppLocalizations l10n) {
    switch (type.toLowerCase()) {
      case 'login_success':
        return l10n.securityEventLoginSuccess;
      default:
        return l10n.securityEventUnknown;
    }
  }
}
