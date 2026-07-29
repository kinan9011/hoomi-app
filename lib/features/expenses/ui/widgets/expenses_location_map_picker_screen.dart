import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../l10n/app_localizations.dart';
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final initial = (widget.initialLat != null && widget.initialLng != null)
        ? (lat: widget.initialLat!, lng: widget.initialLng!)
        : null;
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
            padding: const EdgeInsets.all(16),
            color: colors.surfaceAlt,
            child: Row(
              children: [
                Expanded(
                  child: Text(_picked == null
                      ? '—'
                      : '${_picked!.lat.toStringAsFixed(5)}, ${_picked!.lng.toStringAsFixed(5)}'),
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
                      : () => context.pop(
                            (lat: _picked!.lat, lng: _picked!.lng, name: ''),
                          ),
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