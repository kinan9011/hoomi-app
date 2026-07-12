// Phase 111 — UI-15. MCP info screen (endpoint + capabilities + connect).

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/mcp_info_controller.dart';

/// Information + connection help for the MCP JSON-RPC 2.0 endpoint.
class ExpensesMcpInfoScreen extends ConsumerWidget {
  const ExpensesMcpInfoScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(mcpInfoControllerProvider);
    final controller = ref.read(mcpInfoControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.expensesMcpTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_outlined),
            onPressed: controller.probe,
          ),
        ],
      ),
      body: SafeArea(
        child: switch (state.status) {
          McpInfoStatus.loading =>
            const Center(child: CircularProgressIndicator()),
          McpInfoStatus.error => _ErrorBody(
              message: state.error?.toString() ?? '',
              onRetry: controller.probe,
              colors: colors,
            ),
          McpInfoStatus.loaded => _LoadedBody(
              info: state.info,
              l10n: l10n,
              colors: colors,
            ),
        },
      ),
    );
  }
}

class _LoadedBody extends StatelessWidget {
  const _LoadedBody({
    required this.info,
    required this.l10n,
    required this.colors,
  });

  final McpInfo info;
  final AppLocalizations l10n;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md)
          .copyWith(top: HoomiSpacing.lg, bottom: HoomiSpacing.xl),
      children: [
        _SectionTitle(text: l10n.expensesMcpEndpointSection),
        const SizedBox(height: HoomiSpacing.sm),
        _EndpointCard(
          endpoint: info.endpoint,
          colors: colors,
          copyLabel: l10n.expensesMcpCopyEndpoint,
          copiedLabel: l10n.commonCopied,
        ),
        const SizedBox(height: HoomiSpacing.lg),
        _SectionTitle(text: l10n.expensesMcpCapabilitiesSection),
        const SizedBox(height: HoomiSpacing.sm),
        if (info.tools.isEmpty)
          Text(l10n.expensesMcpNoTools)
        else
          ...info.tools.map(
            (t) => ListTile(
              dense: true,
              leading: const Icon(Icons.bolt_outlined),
              title: Text(t),
            ),
          ),
        const SizedBox(height: HoomiSpacing.lg),
        _SectionTitle(text: l10n.expensesMcpProtocolSection),
        const SizedBox(height: HoomiSpacing.sm),
        ListTile(
          dense: true,
          leading: const Icon(Icons.tag),
          title: Text(
            '${l10n.expensesMcpProtocolVersion}: ${info.protocolVersion}',
          ),
        ),
        const SizedBox(height: HoomiSpacing.lg),
        _SectionTitle(text: l10n.expensesMcpHowToConnectSection),
        const SizedBox(height: HoomiSpacing.sm),
        Text(l10n.expensesMcpConnectHelpBody),
        const SizedBox(height: HoomiSpacing.md),
        _SampleBlock(
          title: l10n.expensesMcpSampleRequest,
          payload: 'POST ${info.endpoint}\n'
              'Content-Type: application/json\n\n'
              '{"jsonrpc":"2.0","id":"1","method":"tools/list"}',
          colors: colors,
          copyLabel: l10n.commonCopy,
          copiedLabel: l10n.commonCopied,
        ),
      ],
    );
  }
}

class _EndpointCard extends StatelessWidget {
  const _EndpointCard({
    required this.endpoint,
    required this.colors,
    required this.copyLabel,
    required this.copiedLabel,
  });

  final String endpoint;
  final HoomiColors colors;
  final String copyLabel;
  final String copiedLabel;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.link),
        title: Text(
          endpoint,
          style: const TextStyle(fontFamily: 'monospace'),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.copy_outlined),
          tooltip: copyLabel,
          onPressed: () async {
            await Clipboard.setData(ClipboardData(text: endpoint));
            if (!context.mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(copiedLabel)),
            );
          },
        ),
      ),
    );
  }
}

class _SampleBlock extends StatelessWidget {
  const _SampleBlock({
    required this.title,
    required this.payload,
    required this.colors,
    required this.copyLabel,
    required this.copiedLabel,
  });

  final String title;
  final String payload;
  final HoomiColors colors;
  final String copyLabel;
  final String copiedLabel;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                IconButton(
                  icon: const Icon(Icons.copy_outlined),
                  tooltip: copyLabel,
                  onPressed: () async {
                    await Clipboard.setData(ClipboardData(text: payload));
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(copiedLabel)),
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),
            SelectableText(
              payload,
              style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context)
          .textTheme
          .titleMedium
          ?.copyWith(fontWeight: FontWeight.w600),
    );
  }
}

class _ErrorBody extends StatelessWidget {
  const _ErrorBody({
    required this.message,
    required this.onRetry,
    required this.colors,
  });

  final String message;
  final VoidCallback onRetry;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline, size: 48, color: colors.inkSoft),
            const SizedBox(height: HoomiSpacing.md),
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: HoomiSpacing.md),
            FilledButton.tonalIcon(
              icon: const Icon(Icons.refresh_outlined),
              label: const Text('Retry'),
              onPressed: onRetry,
            ),
          ],
        ),
      ),
    );
  }
}