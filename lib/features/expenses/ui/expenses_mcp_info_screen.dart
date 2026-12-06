// Phase 111 — UI-15. MCP info screen (endpoint + capabilities + connect).

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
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

    // Drawer entry point → menu at the branch root, Back otherwise.
    final top = shellTopBar(
      context,
      actions: [
        HIconButton(
          icon: Icons.refresh_rounded,
          label: l10n.commonRetry,
          onPressed: state.status == McpInfoStatus.loading
              ? null
              : controller.probe,
        ),
      ],
    );

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: switch (state.status) {
        McpInfoStatus.loaded => _LoadedBody(
          top: top,
          info: state.info,
          l10n: l10n,
          colors: colors,
        ),
        _ => Column(
          children: [
            top,
            Expanded(
              child: state.status == McpInfoStatus.loading
                  ? const LoadingView()
                  : ErrorView(
                      message: l10n.expensesMcpProbeError,
                      onRetry: controller.probe,
                      retryLabel: l10n.commonRetry,
                    ),
            ),
          ],
        ),
      },
    );
  }
}

class _LoadedBody extends StatelessWidget {
  const _LoadedBody({
    required this.top,
    required this.info,
    required this.l10n,
    required this.colors,
  });

  final PreferredSizeWidget top;
  final McpInfo info;
  final AppLocalizations l10n;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final tone = g.modTone(HoomiModule.expenses.hue);
    Widget icon(IconData data) => Icon(data, color: tone.fg);
    return GlassScreen(
      top: top,
      children: [
        BigTitle(title: l10n.expensesMcpTitle, module: HoomiModule.expenses),
        SecTitle(title: l10n.expensesMcpEndpointSection),
        GlassList(
          children: [
            HRow(
              leading: icon(Icons.link_rounded),
              title: SelectableText(
                info.endpoint,
                style: hText(
                  context,
                  15,
                  weight: FontWeight.w600,
                ).copyWith(fontFamily: 'monospace'),
              ),
              trailing: _CopyButton(
                text: info.endpoint,
                label: l10n.expensesMcpCopyEndpoint,
                copiedLabel: l10n.commonCopied,
              ),
            ),
          ],
        ),
        SecTitle(title: l10n.expensesMcpCapabilitiesSection),
        if (info.tools.isEmpty)
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 4),
            child: Text(
              l10n.expensesMcpNoTools,
              style: hText(context, 15, color: g.inkSoft),
            ),
          )
        else
          GlassList(
            children: [
              for (final t in info.tools)
                HRow(leading: icon(Icons.bolt_rounded), title: Text(t)),
            ],
          ),
        SecTitle(title: l10n.expensesMcpProtocolSection),
        GlassList(
          children: [
            HRow(
              leading: icon(Icons.tag_rounded),
              title: Text(
                '${l10n.expensesMcpProtocolVersion}: ${info.protocolVersion}',
              ),
            ),
          ],
        ),
        SecTitle(title: l10n.expensesMcpHowToConnectSection),
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(4, 0, 4, 16),
          child: Text(
            l10n.expensesMcpConnectHelpBody,
            style: hText(context, 15, color: g.inkSoft, height: 1.4),
          ),
        ),
        GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.expensesMcpSampleRequest,
                      style: hText(context, 15, weight: FontWeight.w700),
                    ),
                  ),
                  _CopyButton(
                    text: _samplePayload,
                    label: l10n.commonCopy,
                    copiedLabel: l10n.commonCopied,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: g.field,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: g.hair),
                ),
                child: SelectableText(
                  _samplePayload,
                  style: hText(
                    context,
                    12.5,
                  ).copyWith(fontFamily: 'monospace', height: 1.4),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String get _samplePayload =>
      'POST ${info.endpoint}\n'
      'Authorization: Bearer <token>\n'
      'Content-Type: application/json\n\n'
      '{"jsonrpc":"2.0","id":"1","method":"tools/list"}';
}

class _CopyButton extends StatelessWidget {
  const _CopyButton({
    required this.text,
    required this.label,
    required this.copiedLabel,
  });

  final String text;
  final String label;
  final String copiedLabel;

  @override
  Widget build(BuildContext context) {
    return HIconButton(
      icon: Icons.copy_rounded,
      label: label,
      onPressed: () async {
        await Clipboard.setData(ClipboardData(text: text));
        if (!context.mounted) return;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(copiedLabel)));
      },
    );
  }
}
