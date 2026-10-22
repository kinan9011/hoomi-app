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
import '../../auth/ui/auth_fields.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/homebox_import_controller.dart';
import '../data/migration_providers.dart';
import '../data/source_url.dart';
import '../models/migration_models.dart';
import 'widgets/import_widgets.dart';

enum _Auth { apiKey, password }

/// Homebox import: a CSV export file, or a live server read from the phone
/// (no Hoomi server in between), with photos and files copied over.
class HomeboxImportScreen extends ConsumerStatefulWidget {
  const HomeboxImportScreen({super.key});

  @override
  ConsumerState<HomeboxImportScreen> createState() =>
      _HomeboxImportScreenState();
}

class _HomeboxImportScreenState extends ConsumerState<HomeboxImportScreen> {
  final _form = GlobalKey<FormState>();
  final _url = TextEditingController();
  final _key = TextEditingController();
  final _user = TextEditingController();
  final _pass = TextEditingController();
  _Auth _auth = _Auth.apiKey;
  bool _showPass = false;

  @override
  void dispose() {
    _url.dispose();
    _key.dispose();
    _user.dispose();
    _pass.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    final controller = ref.read(homeboxImportControllerProvider.notifier);
    final res = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['csv'],
      withData: true,
    );
    if (res == null || res.files.isEmpty || !mounted) return;
    final bytes = res.files.single.bytes;
    await controller.importFile(bytes ?? Uint8List(0));
  }

  Future<void> _startLive() async {
    if (!(_form.currentState?.validate() ?? false)) return;
    final base = normalizeSourceUrl(_url.text)!;
    if (isInsecureSourceUrl(base) && !await confirmInsecureUrl(context, base)) {
      return;
    }
    if (!mounted) return;
    final login = _auth == _Auth.apiKey
        ? HomeboxLogin.token(_key.text.trim())
        : HomeboxLogin.password(_user.text.trim(), _pass.text);
    await ref
        .read(homeboxImportControllerProvider.notifier)
        .importLive(base, login);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(homeboxImportControllerProvider);
    final controller = ref.read(homeboxImportControllerProvider.notifier);
    final running =
        state.phase != MigrationPhase.idle &&
        state.phase != MigrationPhase.done &&
        state.phase != MigrationPhase.failed;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: shellTopBar(context),
        children: [
          const BigTitle(title: 'Homebox'),
          if (running)
            _Progress(state: state, onStop: controller.cancel)
          else if (state.phase == MigrationPhase.done)
            _Result(
              state: state,
              onMore: controller.reset,
              onView: () => context.go(Routes.items_),
            )
          else ...[
            if (state.phase == MigrationPhase.failed && state.error != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ImportErrorCard(
                  error: state.error!,
                  detail: state.errorDetail,
                ),
              ),
            ImportSection(
              icon: Icons.upload_file_outlined,
              title: l10n.migrationFromFile,
              children: [
                ImportNote(l10n.migrationHomeboxFileHint),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: HButton.tonal(
                    key: const ValueKey('homebox-pick-file'),
                    icon: Icons.folder_open_rounded,
                    label: l10n.migrationHomeboxFilePick,
                    onPressed: _pickFile,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ImportSection(
              icon: Icons.dns_outlined,
              title: l10n.migrationFromServer,
              children: [
                if (kIsWeb)
                  ImportNote(l10n.migrationLiveWebUnavailable)
                else
                  _liveForm(l10n),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _liveForm(AppLocalizations l10n) {
    String? required(String? v) =>
        (v == null || v.trim().isEmpty) ? l10n.migrationFieldRequired : null;
    return Form(
      key: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ImportNote(l10n.migrationHomeboxLiveHint),
          ImportField(
            label: l10n.migrationServerUrl,
            controller: _url,
            hint: l10n.migrationServerUrlHint,
            keyboardType: TextInputType.url,
            validator: (v) => (v == null || normalizeSourceUrl(v) == null)
                ? l10n.migrationInvalidUrl
                : null,
          ),
          const SizedBox(height: 14),
          HSeg<_Auth>(
            value: _auth,
            onChanged: (v) => setState(() => _auth = v),
            options: [
              HSegOption(value: _Auth.apiKey, label: l10n.migrationAuthApiKey),
              HSegOption(
                value: _Auth.password,
                label: l10n.migrationAuthPassword,
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (_auth == _Auth.apiKey)
            ImportField(
              label: l10n.migrationApiKey,
              controller: _key,
              obscure: true,
              validator: required,
            )
          else ...[
            ImportField(
              label: l10n.migrationUsername,
              controller: _user,
              keyboardType: TextInputType.emailAddress,
              validator: required,
            ),
            const SizedBox(height: 14),
            ImportField(
              label: l10n.migrationPassword,
              controller: _pass,
              obscure: !_showPass,
              validator: required,
              suffixIcon: PasswordVisibilityButton(
                obscured: !_showPass,
                onPressed: () => setState(() => _showPass = !_showPass),
                showTooltip: l10n.showPassword,
                hideTooltip: l10n.hidePassword,
              ),
            ),
          ],
          const SizedBox(height: 18),
          HButton(
            key: const ValueKey('homebox-start-live'),
            full: true,
            icon: Icons.sync_rounded,
            label: l10n.migrationConnectImport,
            onPressed: _startLive,
          ),
        ],
      ),
    );
  }
}

class _Progress extends StatelessWidget {
  const _Progress({required this.state, required this.onStop});

  final HomeboxImportState state;
  final VoidCallback onStop;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final (label, value) = switch (state.phase) {
      MigrationPhase.fetching => (
        l10n.migrationPhaseFetching(state.fetched, state.fetchTotal),
        state.fetchTotal == 0 ? null : state.fetched / state.fetchTotal,
      ),
      MigrationPhase.importing => (l10n.migrationPhaseImporting, null),
      MigrationPhase.attachments => (
        l10n.migrationPhaseFiles(state.filesDone, state.filesTotal),
        state.filesTotal == 0 ? null : state.filesDone / state.filesTotal,
      ),
      _ => (l10n.migrationPhaseConnecting, null),
    };
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            liveRegion: true,
            child: Text(
              label,
              style: hText(context, 16, weight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(value: value),
          if (state.currentItem.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              state.currentItem,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: hText(context, 14, color: g.inkSoft),
            ),
          ],
          const SizedBox(height: 14),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: HButton.ghost(
              label: l10n.migrationCancel,
              onPressed: onStop,
            ),
          ),
        ],
      ),
    );
  }
}

class _Result extends StatelessWidget {
  const _Result({
    required this.state,
    required this.onMore,
    required this.onView,
  });

  final HomeboxImportState state;
  final VoidCallback onMore;
  final VoidCallback onView;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final copied = state.filesDone - state.failures.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ImportSection(
          icon: Icons.check_circle_outline_rounded,
          title: l10n.migrationDoneTitle,
          children: [
            Text(
              l10n.migrationDoneItems(state.importedItems),
              style: hText(context, 16, weight: FontWeight.w700),
            ),
            if (state.skippedItems > 0)
              Text(
                l10n.migrationDoneSkipped(state.skippedItems),
                style: hText(context, 14.5, color: g.inkSoft),
              ),
            if (copied > 0)
              Text(
                l10n.migrationDoneFiles(copied),
                style: hText(context, 14.5, color: g.inkSoft),
              ),
            if (state.filesUnavailable) ...[
              const SizedBox(height: 10),
              Text(
                l10n.migrationFilesUnavailable,
                style: hText(context, 14.5, color: g.warn.fg),
              ),
            ],
          ],
        ),
        if (state.failures.isNotEmpty) ...[
          const SizedBox(height: 12),
          ImportSection(
            icon: Icons.warning_amber_rounded,
            title: l10n.migrationFilesFailedTitle(state.failures.length),
            children: [
              for (final f in state.failures)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text(
                    l10n.migrationFileFailedRow(
                      f.fileName,
                      f.itemName,
                      f.reason,
                    ),
                    style: hText(context, 14, color: g.inkSoft),
                  ),
                ),
            ],
          ),
        ],
        const SizedBox(height: 16),
        HButton(
          full: true,
          icon: Icons.inventory_2_outlined,
          label: l10n.migrationViewItems,
          onPressed: onView,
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
