import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/location_service.dart';
import '../expenses_transactions_map_view.dart';

class ExpensesLocationMapPickerScreen extends ConsumerStatefulWidget {
  const ExpensesLocationMapPickerScreen({
    super.key,
    this.initialLat,
    this.initialLng,
  });

  final double? initialLat;
  final double? initialLng;

  @override
  ConsumerState<ExpensesLocationMapPickerScreen> createState() =>
      _ExpensesLocationMapPickerScreenState();
}

class _ExpensesLocationMapPickerScreenState
    extends ConsumerState<ExpensesLocationMapPickerScreen> {
  MapLatLng? _picked;

  /// Without a starting point the map would centre on 0,0 (open ocean); use
  /// the device position when available so the user starts nearby.
  MapLatLng? _deviceCentre;

  bool get _hasInitial =>
      widget.initialLat != null && widget.initialLng != null;

  @override
  void initState() {
    super.initState();
    if (!_hasInitial) _locateDevice();
  }

  Future<void> _locateDevice() async {
    try {
      final pos = await ref.read(locationServiceProvider).getCurrentPosition();
      if (!mounted || pos == null) return;
      setState(() => _deviceCentre = (lat: pos.lat, lng: pos.lng));
    } catch (_) {
      // Fall back to the transactions' centre.
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final MapLatLng? initial = _hasInitial
        ? (lat: widget.initialLat!, lng: widget.initialLng!)
        : _deviceCentre;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.expensesFormLocationPickOnMapTitle)),
      body: Column(
        children: [
          Expanded(
            child: ExpensesTransactionsMapView(
              initialCentre: initial,
              pickMode: true,
              pendingLatLng: _picked,
              onTapPosition: (p) => setState(() => _picked = p),
            ),
          ),
          Container(
            padding: EdgeInsets.fromLTRB(
              16,
              16,
              16,
              16 + MediaQuery.paddingOf(context).bottom,
            ),
            color: colors.surfaceAlt,
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _picked == null
                        ? l10n.expensesFormLocationNotPicked
                        : '${_picked!.lat.toStringAsFixed(5)}, ${_picked!.lng.toStringAsFixed(5)}',
                  ),
                ),
                TextButton(
                  onPressed: () => context.pop(),
                  child: Text(l10n.commonCancel),
                ),
                const SizedBox(width: 8),
                FilledButton.icon(
                  icon: const Icon(Icons.check),
                  onPressed: _picked == null
                      ? null
                      : () => context.pop(_picked!),
                  label: Text(l10n.expensesFormLocationConfirmSelection),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
