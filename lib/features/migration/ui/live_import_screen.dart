import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/generated/manifest.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/migration_providers.dart';
import '../data/source_url.dart';
import '../models/migration_models.dart';
import 'widgets/import_widgets.dart';

/// Import from a service on the user's own server (Wallos, Firefly III,
/// Mealie, Tandoor, Grocy): URL and key, a preview of what was found, then
/// the import. The phone reads the server, so LAN addresses work.
class LiveImportScreen extends ConsumerStatefulWidget {
  const LiveImportScreen({super.key, required this.source});

  final LiveSourceId source;

  @override
  ConsumerState<LiveImportScreen> createState() => _LiveImportScreenState();
}

class _LiveImportScreenState extends ConsumerState<LiveImportScreen> {
  final _form = GlobalKey<FormState>();
  final _url = TextEditingController();
  final _key = TextEditingController();

  @override
  void dispose() {
    _url.dispose();
    _key.dispose();
    super.dispose();
  }

  Future<void> _connect() async {
    if (!(_form.currentState?.validate() ?? false)) return;
    final base = normalizeSourceUrl(_url.text)!;
    final controller = ref.read(
      liveImportControllerProvider(widget.source).notifier,
    );
    // The key goes to the user's server in the clear over http.
    if (isInsecureSourceUrl(base) && !await confirmInsecureUrl(context, base)) {
      return;
    }
    await controller.connect(base, _key.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final provider = liveImportControllerProvider(widget.source);
    final state = ref.watch(provider);
    final controller = ref.read(provider.notifier);
    final info = _infoFor(l10n, widget.source);
    final busy =
        state.phase == MigrationPhase.connecting ||
        state.phase == MigrationPhase.importing;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: shellTopBar(context),
        children: [
          BigTitle(title: info.title),
          if (state.phase == MigrationPhase.done && state.summary != null)
            _Result(
              summary: state.summary!,
              viewLabel: info.viewLabel,
              viewRoute: info.viewRoute,
              onMore: controller.reset,
            )
          else ...[
            if (state.error != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ImportErrorCard(
                  error: state.error!,
                  detail: state.errorDetail,
                ),
              ),
            if (busy)
              _Progress(state: state, onStop: controller.cancel)
            else if (state.counts.isNotEmpty)
              _Found(
                counts: state.counts,
                onImport: controller.runImport,
                onBack: controller.reset,
              )
            else
              _connectStep(l10n, info),
          ],
        ],
      ),
    );
  }

  Widget _connectStep(AppLocalizations l10n, _Info info) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ImportNote(info.hint),
        ImportSection(
          icon: Icons.dns_outlined,
          title: l10n.migrationFromServer,
          children: [
            if (kIsWeb)
              ImportNote(l10n.migrationLiveWebUnavailable)
            else
              Form(
                key: _form,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ImportField(
                      label: l10n.migrationServerUrl,
                      controller: _url,
                      hint: l10n.migrationServerUrlHint,
                      keyboardType: TextInputType.url,
                      validator: (v) =>
                          (v == null || normalizeSourceUrl(v) == null)
                          ? l10n.migrationInvalidUrl
                          : null,
                    ),
                    const SizedBox(height: 12),
                    ImportField(
                      label: l10n.migrationApiKey,
                      controller: _key,
                      obscure: true,
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? l10n.migrationFieldRequired
                          : null,
                    ),
                    const SizedBox(height: 14),
                    HButton(
                      key: ValueKey('live-read-${widget.source.name}'),
                      full: true,
                      icon: Icons.sync_rounded,
                      label: l10n.migrationLiveRead,
                      onPressed: _connect,
                    ),
                  ],
                ),
              ),
          ],
        ),
        if (widget.source == LiveSourceId.firefly) ...[
          const SizedBox(height: 12),
          ImportSection(
            icon: Icons.upload_file_outlined,
            title: l10n.migrationFromFile,
            children: [
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: HButton.tonal(
                  key: const ValueKey('live-firefly-file'),
                  icon: Icons.folder_open_rounded,
                  label: l10n.migrationFireflyFile,
                  onPressed: () =>
                      context.push('${Routes.importHub_}/bank?format=firefly'),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _Info {
  const _Info(this.title, this.hint, this.viewLabel, this.viewRoute);

  final String title;
  final String hint;
  final String viewLabel;
  final String viewRoute;
}

_Info _infoFor(AppLocalizations l10n, LiveSourceId s) => switch (s) {
  LiveSourceId.wallos => _Info(
    'Wallos',
    l10n.migrationWallosHint,
    l10n.migrationViewSubscriptions,
    Routes.subscriptionTrackerRoot_,
  ),
  LiveSourceId.firefly => _Info(
    'Firefly III',
    l10n.migrationFireflyHint,
    l10n.migrationViewExpenses,
    Routes.expensesRoot_,
  ),
  LiveSourceId.mealie => _Info(
    'Mealie',
    l10n.migrationMealieHint,
    l10n.migrationViewRecipes,
    Routes.recipesRoot_,
  ),
  LiveSourceId.tandoor => _Info(
    'Tandoor',
    l10n.migrationTandoorHint,
    l10n.migrationViewRecipes,
    Routes.recipesRoot_,
  ),
  LiveSourceId.grocy => _Info(
    'Grocy',
    l10n.migrationGrocyHint,
    l10n.migrationViewPantry,
    Routes.pantryRoot_,
  ),
};

class _Progress extends StatelessWidget {
  const _Progress({required this.state, required this.onStop});

  final LiveImportState state;
  final VoidCallback onStop;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final writing = state.phase == MigrationPhase.importing;
    final counted = state.total > 0;
    final label = switch ((writing, counted)) {
      (false, false) => l10n.migrationPhaseConnecting,
      (false, true) => l10n.migrationLiveProgressReading(
        state.done,
        state.total,
      ),
      (true, false) => l10n.migrationPhaseImporting,
      (true, true) => l10n.migrationLiveProgressWriting(
        state.done,
        state.total,
      ),
    };
    return ImportSection(
      icon: Icons.sync_rounded,
      title: label,
      children: [
        Semantics(
          liveRegion: true,
          label: label,
          child: LinearProgressIndicator(
            value: counted ? state.done / state.total : null,
          ),
        ),
        const SizedBox(height: 14),
        HButton.tonal(
          key: const ValueKey('live-stop'),
          icon: Icons.stop_rounded,
          label: l10n.migrationCancel,
          onPressed: onStop,
        ),
      ],
    );
  }
}

class _Found extends StatelessWidget {
  const _Found({
    required this.counts,
    required this.onImport,
    required this.onBack,
  });

  final Map<LiveKind, int> counts;
  final VoidCallback onImport;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    String label(LiveKind k, int n) => switch (k) {
      LiveKind.subscriptions => l10n.migrationLiveSubscriptions(n),
      LiveKind.accounts => l10n.migrationLiveAccounts(n),
      LiveKind.transactions => l10n.migrationLiveTransactions(n),
      LiveKind.recipes => l10n.migrationLiveRecipes(n),
      LiveKind.locations => l10n.migrationLiveLocations(n),
      LiveKind.products => l10n.migrationLiveProducts(n),
      LiveKind.shoppingLists => l10n.migrationLiveShoppingLists(n),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SecTitle(title: l10n.migrationLiveFound),
        GlassList(
          children: [
            for (final e in counts.entries)
              if (e.value > 0)
                HRow(
                  leading: const Icon(Icons.check_circle_outline_rounded),
                  title: Text(label(e.key, e.value)),
                ),
          ],
        ),
        const SizedBox(height: 16),
        HButton(
          key: const ValueKey('live-run-import'),
          full: true,
          icon: Icons.download_done_rounded,
          label: l10n.migrationLiveImport,
          onPressed: onImport,
        ),
        const SizedBox(height: 8),
        HButton.ghost(full: true, label: l10n.commonCancel, onPressed: onBack),
      ],
    );
  }
}

class _Result extends StatelessWidget {
  const _Result({
    required this.summary,
    required this.viewLabel,
    required this.viewRoute,
    required this.onMore,
  });

  final ImportSummary summary;
  final String viewLabel;
  final String viewRoute;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ImportSection(
          icon: Icons.check_circle_outline_rounded,
          title: l10n.migrationDoneTitle,
          children: [
            Text(
              l10n.migrationSummaryImported(summary.imported),
              style: hText(context, 16, weight: FontWeight.w700),
            ),
            if (summary.skipped > 0)
              Text(
                l10n.migrationSummarySkipped(summary.skipped),
                style: hText(context, 14.5, color: g.inkSoft),
              ),
          ],
        ),
        if (summary.errors.isNotEmpty) ...[
          const SizedBox(height: 12),
          ImportSection(
            icon: Icons.warning_amber_rounded,
            title: l10n.migrationSummaryErrors,
            children: [
              for (final e in summary.errors)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text(e, style: hText(context, 14, color: g.inkSoft)),
                ),
            ],
          ),
        ],
        const SizedBox(height: 16),
        HButton(
          key: const ValueKey('live-view'),
          full: true,
          icon: Icons.arrow_forward_rounded,
          label: viewLabel,
          onPressed: () => context.go(viewRoute),
        ),
        const SizedBox(height: 8),
        HButton.ghost(
          full: true,
          label: l10n.migrationImportMore,
          onPressed: onMore,
        ),
      ],
    );
  }
}
