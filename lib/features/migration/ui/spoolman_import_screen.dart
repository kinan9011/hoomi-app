import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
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

/// Spoolman import: spools from the user's Spoolman server (read by the
/// phone) or from a saved JSON export, with Spoolman locations matched to
/// Hoomi locations by name before the import.
class SpoolmanImportScreen extends ConsumerStatefulWidget {
  const SpoolmanImportScreen({super.key});

  @override
  ConsumerState<SpoolmanImportScreen> createState() =>
      _SpoolmanImportScreenState();
}

class _SpoolmanImportScreenState extends ConsumerState<SpoolmanImportScreen> {
  final _form = GlobalKey<FormState>();
  final _url = TextEditingController();
  bool _creating = false;

  @override
  void dispose() {
    _url.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    final controller = ref.read(spoolmanImportControllerProvider.notifier);
    final file = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: const ['json'],
    );
    if (file == null || !mounted) return;
    final bytes = await file.readAsBytes().catchError((_) => Uint8List(0));
    if (!mounted) return;
    await controller.loadFromFile(bytes);
  }

  Future<void> _readServer() async {
    if (!(_form.currentState?.validate() ?? false)) return;
    await ref
        .read(spoolmanImportControllerProvider.notifier)
        .loadFromServer(normalizeSourceUrl(_url.text)!);
  }

  Future<void> _createMissing() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _creating = true);
    final failed = await ref
        .read(spoolmanImportControllerProvider.notifier)
        .createMissingLocations();
    if (!mounted) return;
    setState(() => _creating = false);
    if (failed > 0) {
      showHToast(
        context,
        l10n.migrationCreateFailed(failed),
        icon: Icons.error_rounded,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(spoolmanImportControllerProvider);
    final controller = ref.read(spoolmanImportControllerProvider.notifier);
    final loaded = state.spoolCount > 0;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: shellTopBar(context),
        children: [
          const BigTitle(title: 'Spoolman'),
          if (state.phase == MigrationPhase.done && state.summary != null)
            _Result(summary: state.summary!, onMore: controller.reset)
          else ...[
            if (state.error != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ImportErrorCard(
                  error: state.error!,
                  detail: state.errorDetail,
                ),
              ),
            if (loaded)
              _Prepare(
                state: state,
                creating: _creating,
                onCreate: _createMissing,
                onImport: controller.runImport,
                onBack: controller.reset,
              )
            else
              _source(state),
          ],
        ],
      ),
    );
  }

  Widget _source(SpoolmanImportState state) {
    final l10n = AppLocalizations.of(context)!;
    final busy = state.phase == MigrationPhase.connecting;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ImportNote(l10n.migrationSpoolmanHint),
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
                      enabled: !busy,
                      onChanged: (_) => setState(() {}),
                      validator: (v) =>
                          (v == null || normalizeSourceUrl(v) == null)
                          ? l10n.migrationInvalidUrl
                          : null,
                    ),
                    if (_isHttp) ...[
                      const SizedBox(height: 10),
                      ImportNote(l10n.migrationInsecureReadOnly),
                    ],
                    const SizedBox(height: 14),
                    HButton(
                      key: const ValueKey('spoolman-read-server'),
                      full: true,
                      icon: Icons.sync_rounded,
                      label: l10n.migrationSpoolmanLoad,
                      loading: busy,
                      onPressed: busy ? null : _readServer,
                    ),
                  ],
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
        ImportSection(
          icon: Icons.upload_file_outlined,
          title: l10n.migrationFromFile,
          children: [
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: HButton.tonal(
                key: const ValueKey('spoolman-pick-file'),
                icon: Icons.folder_open_rounded,
                label: l10n.migrationSpoolmanPickFile,
                onPressed: busy ? null : _pickFile,
              ),
            ),
          ],
        ),
      ],
    );
  }

  bool get _isHttp {
    final base = normalizeSourceUrl(_url.text);
    return base != null && isInsecureSourceUrl(base);
  }
}

class _Prepare extends StatelessWidget {
  const _Prepare({
    required this.state,
    required this.creating,
    required this.onCreate,
    required this.onImport,
    required this.onBack,
  });

  final SpoolmanImportState state;
  final bool creating;
  final VoidCallback onCreate;
  final VoidCallback onImport;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final importing = state.phase == MigrationPhase.importing;
    final missing = [
      for (final n in state.locationNames)
        if (!state.locationMap.containsKey(n)) n,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text(
            l10n.migrationSpoolmanFound(state.spoolCount),
            style: hText(context, 17, weight: FontWeight.w800),
          ),
        ),
        if (state.locationNames.isNotEmpty && state.locationsLoaded) ...[
          SecTitle(title: l10n.migrationLocationsTitle),
          ImportNote(l10n.migrationLocationsHint),
          GlassList(
            children: [
              for (final n in state.locationNames)
                HRow(
                  leading: Icon(
                    state.locationMap.containsKey(n)
                        ? Icons.check_circle_outline_rounded
                        : Icons.help_outline_rounded,
                    color: state.locationMap.containsKey(n)
                        ? g.ok.fg
                        : g.inkMuted,
                  ),
                  title: Text(n),
                  subtitle: Text(
                    '${l10n.migrationLocationSpools(state.locationSpools[n] ?? 0)}'
                    ' · '
                    '${state.locationMap.containsKey(n) ? l10n.migrationLocationMatched : l10n.migrationLocationMissing}',
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          if (missing.isNotEmpty) ...[
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: HButton.tonal(
                key: const ValueKey('spoolman-create-missing'),
                icon: Icons.add_location_alt_outlined,
                label: l10n.migrationCreateMissing,
                loading: creating,
                onPressed: (creating || importing) ? null : onCreate,
              ),
            ),
            const SizedBox(height: 8),
            ImportNote(l10n.migrationLocationsSkip),
          ],
        ],
        const SizedBox(height: 8),
        HButton(
          key: const ValueKey('spoolman-run-import'),
          full: true,
          icon: Icons.download_done_rounded,
          label: l10n.migrationImportSpools,
          loading: importing,
          onPressed: (importing || creating) ? null : onImport,
        ),
        const SizedBox(height: 8),
        HButton.ghost(
          full: true,
          label: l10n.commonCancel,
          onPressed: importing ? null : onBack,
        ),
      ],
    );
  }
}

class _Result extends StatelessWidget {
  const _Result({required this.summary, required this.onMore});

  final ImportSummary summary;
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
          full: true,
          icon: Icons.print_outlined,
          label: l10n.migrationViewSpools,
          onPressed: () => context.go(Routes.printingRoot_),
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
