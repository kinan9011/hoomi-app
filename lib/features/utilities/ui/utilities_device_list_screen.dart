import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/fold_aware_pane.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/utilities_device_list_controller.dart';
import '../models/utilities_models.dart';

// ─── Screen ───────────────────────────────────────────────────────────────────

class UtilitiesDeviceListScreen extends ConsumerWidget {
  const UtilitiesDeviceListScreen({super.key, required this.meterId});

  final String meterId;
  // final bool showAppBar;
  // Future constructor integration: this.showAppBar = true,

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(deviceListControllerProvider(meterId));
    final controller = ref.read(deviceListControllerProvider(meterId).notifier);

    if (state.backgroundError) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.utilitiesDeleteDeviceError)),
          );
          controller.clearBackgroundError();
        }
      });
    }

    if (state.status == DeviceListStatus.loading && state.devices.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.utilitiesDevicesTitle)),
        body: _responsiveBody(const LoadingView()),
      );
    }

    if (state.status == DeviceListStatus.failure && state.devices.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.utilitiesDevicesTitle)),
        body: _responsiveBody(
          ErrorView(
            message: l10n.utilitiesDevicesLoadError,
            retryLabel: l10n.retry,
            onRetry: controller.load,
          ),
        ),
      );
    }

    if (state.status == DeviceListStatus.empty && state.devices.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.utilitiesDevicesTitle)),
        body: _responsiveBody(
          EmptyStateView(
            icon: Icons.devices_outlined,
            title: l10n.utilitiesDevicesEmpty,
            subtitle: l10n.utilitiesDevicesEmptyBody,
            action: FilledButton.icon(
              onPressed: () => _showDeviceDialog(context, ref, null, l10n),
              icon: const Icon(Icons.add),
              label: Text(l10n.utilitiesAddDeviceTooltip),
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          tooltip: l10n.utilitiesAddDeviceTooltip,
          backgroundColor: colors.accent,
          foregroundColor: colors.accentInk,
          onPressed: () => _showDeviceDialog(context, ref, null, l10n),
          child: const Icon(Icons.add),
        ),
      );
    }

    return Scaffold(
      // appBar: showAppBar ? _buildAppBar(context) : null,
      appBar: AppBar(title: Text(l10n.utilitiesDevicesTitle)),
      body: _responsiveBody(
        ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
          itemCount: state.devices.length,
          separatorBuilder: (context2, index2) =>
              Divider(color: colors.hairlineSoft),
          itemBuilder: (context, index) {
            final device = state.devices[index];
            return _buildDeviceRow(context, ref, device, l10n, colors);
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.utilitiesAddDeviceTooltip,
        backgroundColor: colors.accent,
        foregroundColor: colors.accentInk,
        onPressed: () => _showDeviceDialog(context, ref, null, l10n),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _responsiveBody(Widget child) {
    return SafeArea(
      child: HoomiFoldAwarePane(
        child: HoomiOneUiResponsiveContent(
          maxWidth: HoomiOneUi.detailMaxContentWidth,
          padding: EdgeInsets.zero,
          child: child,
        ),
      ),
    );
  }

  Widget _buildDeviceRow(
    BuildContext context,
    WidgetRef ref,
    MeterDeviceOut device,
    AppLocalizations l10n,
    HoomiColors colors,
  ) {
    return Dismissible(
      key: ValueKey(device.id),
      direction: DismissDirection.endToStart,
      background: Container(
        color: colors.danger.withValues(alpha: 0.12),
        alignment: AlignmentDirectional.centerEnd,
        padding: const EdgeInsetsDirectional.only(end: HoomiSpacing.lg),
        child: Icon(Icons.delete_outline, color: colors.danger, size: 24),
      ),
      confirmDismiss: (_) => _showDeleteSheet(context, l10n, colors),
      onDismissed: (_) => ref
          .read(deviceListControllerProvider(meterId).notifier)
          .delete(device.id),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.sm,
        ),
        leading: Icon(Icons.devices_outlined, color: colors.inkSoft, size: 22),
        title: Semantics(
          label: device.name,
          button: true,
          child: Text(
            device.name,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: colors.ink,
            ),
          ),
        ),
        subtitle: device.externalId != null
            ? Text(
                device.externalId!,
                style: TextStyle(fontSize: 14, color: colors.inkMuted),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              )
            : null,
        trailing: Icon(Icons.chevron_right, color: colors.inkMuted, size: 20),
        onTap: () => _showDeviceDialog(context, ref, device, l10n),
      ),
    );
  }

  Future<bool?> _showDeleteSheet(
    BuildContext context,
    AppLocalizations l10n,
    HoomiColors colors,
  ) {
    return showModalBottomSheet<bool?>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.delete_outline, size: 48, color: colors.danger),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.utilitiesDeleteDeviceTitle,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.utilitiesDeleteDeviceBody,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: colors.inkMuted,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.xl),
            Semantics(
              button: true,
              label: l10n.utilitiesDeleteDeviceConfirm,
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: colors.danger),
                  onPressed: () => Navigator.pop(ctx, true),
                  child: Text(l10n.utilitiesDeleteDeviceConfirm),
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l10n.utilitiesDeleteDeviceCancel),
            ),
            const SizedBox(height: HoomiSpacing.lg),
          ],
        ),
      ),
    );
  }

  void _showDeviceDialog(
    BuildContext context,
    WidgetRef ref,
    MeterDeviceOut? device,
    AppLocalizations l10n,
  ) {
    showDialog<void>(
      context: context,
      builder: (_) => _DeviceDialog(
        device: device,
        onSave: (name, externalId, active) async {
          if (device == null) {
            await ref
                .read(deviceListControllerProvider(meterId).notifier)
                .add(
                  MeterDeviceCreate(
                    meterId: meterId,
                    name: name,
                    externalId: externalId,
                    active: active,
                  ),
                );
          } else {
            await ref
                .read(deviceListControllerProvider(meterId).notifier)
                .rename(
                  device.id,
                  MeterDeviceUpdate(
                    name: name,
                    externalId: externalId,
                    active: active,
                  ),
                );
          }
        },
        onSaveError: () {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.utilitiesDeviceSaveError)),
            );
          }
        },
      ),
    );
  }
}

// ─── Device Dialog ────────────────────────────────────────────────────────────

class _DeviceDialog extends StatefulWidget {
  const _DeviceDialog({
    this.device,
    required this.onSave,
    required this.onSaveError,
  });

  final MeterDeviceOut? device;
  final Future<void> Function(String name, String? externalId, bool active)
  onSave;
  final VoidCallback onSaveError;

  @override
  State<_DeviceDialog> createState() => _DeviceDialogState();
}

class _DeviceDialogState extends State<_DeviceDialog> {
  late final TextEditingController _nameController;
  late final TextEditingController _externalIdController;
  bool _active = true;

  String? _nameError;
  bool _submitting = false;

  bool get _isEdit => widget.device != null;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.device?.name ?? '');
    _externalIdController = TextEditingController(
      text: widget.device?.externalId ?? '',
    );
    _active = widget.device?.active ?? true;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _externalIdController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context)!;
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      setState(() => _nameError = l10n.utilitiesDeviceNameRequired);
      return;
    }
    setState(() {
      _nameError = null;
      _submitting = true;
    });

    final externalId = _externalIdController.text.trim();
    final ext = externalId.isEmpty ? null : externalId;

    try {
      await widget.onSave(name, ext, _active);
      if (!mounted) return;
      Navigator.of(context).pop();
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      Navigator.of(context).pop();
      widget.onSaveError();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AlertDialog(
      title: Text(
        _isEdit
            ? l10n.utilitiesDeviceRenameTitle
            : l10n.utilitiesDeviceAddTitle,
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _nameController,
            autofocus: true,
            decoration: InputDecoration(
              labelText: l10n.utilitiesDeviceNameLabel,
              hintText: l10n.utilitiesDeviceNameHint,
              errorText: _nameError,
            ),
            onChanged: (_) {
              if (_nameError != null) setState(() => _nameError = null);
            },
          ),
          const SizedBox(height: HoomiSpacing.sm),
          TextField(
            controller: _externalIdController,
            decoration: InputDecoration(
              labelText: l10n.utilitiesDeviceExternalIdLabel,
              hintText: l10n.utilitiesDeviceExternalIdHint,
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          SwitchListTile(
            value: _active,
            onChanged: (v) => setState(() => _active = v),
            title: Text(l10n.utilitiesDeviceActiveLabel),
            contentPadding: EdgeInsets.zero,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: _submitting ? null : () => Navigator.of(context).pop(),
          child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
        ),
        FilledButton(
          onPressed: _submitting ? null : _save,
          child: _submitting
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(l10n.utilitiesDeviceSave),
        ),
      ],
    );
  }
}
