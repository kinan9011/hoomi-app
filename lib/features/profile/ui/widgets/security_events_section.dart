import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../data/security_repository.dart';
import '../../models/security_models.dart';

class SecurityEventsSection extends ConsumerStatefulWidget {
  const SecurityEventsSection({super.key});

  @override
  ConsumerState<SecurityEventsSection> createState() =>
      _SecurityEventsSectionState();
}

class _SecurityEventsSectionState
    extends ConsumerState<SecurityEventsSection> {
  bool _expanded = false;
  Future<List<SecurityEvent>>? _eventsFuture;

  void _onExpansionChanged(bool expanded) {
    setState(() {
      _expanded = expanded;
      if (expanded && _eventsFuture == null) {
        _eventsFuture =
            ref.read(securityRepositoryProvider).fetchSecurityEvents();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ExpansionTile(
      leading: const Icon(Icons.history_outlined),
      title: Text('Recent Security Events', style: theme.textTheme.titleMedium),
      onExpansionChanged: _onExpansionChanged,
      children: [
        if (!_expanded)
          const SizedBox.shrink()
        else
          FutureBuilder<List<SecurityEvent>>(
            future: _eventsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Padding(
                  padding: EdgeInsets.all(HoomiSpacing.md),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              if (snapshot.hasError) {
                return Padding(
                  padding: const EdgeInsets.all(HoomiSpacing.md),
                  child: Text(
                    'Failed to load security events',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.error,
                    ),
                  ),
                );
              }
              final events = (snapshot.data ?? []).take(5).toList();
              if (events.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.all(HoomiSpacing.md),
                  child: Center(child: Text('No recent security events')),
                );
              }
              return Column(
                children: events.map((e) => _EventTile(event: e)).toList(),
              );
            },
          ),
      ],
    );
  }
}

class _EventTile extends StatelessWidget {
  const _EventTile({required this.event});

  final SecurityEvent event;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final subtitle = [
      if (event.ipAddress.isNotEmpty) event.ipAddress,
      _formatDate(event.createdAt),
    ].join(' · ');

    return ListTile(
      leading: const Icon(Icons.shield_outlined),
      title: Text(_humanize(event.eventType), style: theme.textTheme.bodyMedium),
      subtitle: Text(subtitle),
    );
  }

  String _humanize(String s) =>
      s.replaceAll('_', ' ').split(' ').map((w) =>
          w.isEmpty ? w : '${w[0].toUpperCase()}${w.substring(1)}').join(' ');

  String _formatDate(DateTime dt) =>
      '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';
}
