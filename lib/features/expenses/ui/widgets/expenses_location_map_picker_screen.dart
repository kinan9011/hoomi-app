import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/location_service.dart';
import '../expenses_transactions_map_view.dart';

/// Full-screen location picker: tap the map (in a glass card), then
/// "Use this location" returns the coordinates to the transaction form.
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
    final g = context.glass;
    final mq = MediaQuery.of(context);
    final MapLatLng? initial = _hasInitial
        ? (lat: widget.initialLat!, lng: widget.initialLng!)
        : _deviceCentre;
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        children: [
          // Own bar (route has no shell chrome): back + title.
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(
              16,
              mq.padding.top + 10,
              16,
              6,
            ),
            child: Row(
              children: [
                HIconButton(
                  icon: Icons.arrow_back_rounded,
                  label: l10n.commonBack,
                  onPressed: () => Navigator.of(context).maybePop(),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text(
                      l10n.expensesFormLocationPickOnMapTitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: hText(context, 17, weight: FontWeight.w800),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ExpensesTransactionsMapView(
              initialCentre: initial,
              pickMode: true,
              pendingLatLng: _picked,
              onTapPosition: (p) => setState(() => _picked = p),
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(
              16,
              0,
              16,
              16 + mq.padding.bottom,
            ),
            child: GlassCard(
              padding: const EdgeInsets.all(12),
              // Cancel / Confirm are never inside a scroll view, so they stay
              // fully visible; the coordinate text is capped at two lines and
              // the map's points list gives up height instead.
              child: Wrap(
                alignment: WrapAlignment.end,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 10,
                runSpacing: 10,
                children: [
                  ConstrainedBox(
                    constraints: const BoxConstraints(minWidth: 140),
                    child: Text(
                      _picked == null
                          ? l10n.expensesFormLocationNotPicked
                          : '${_picked!.lat.toStringAsFixed(5)}, ${_picked!.lng.toStringAsFixed(5)}',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: hText(
                        context,
                        14.5,
                        weight: FontWeight.w700,
                        color: g.inkSoft,
                      ),
                    ),
                  ),
                  HButton.glass(
                    label: l10n.commonCancel,
                    onPressed: () => context.pop(),
                  ),
                  HButton(
                    icon: Icons.check,
                    label: l10n.expensesFormLocationConfirmSelection,
                    onPressed: _picked == null
                        ? null
                        : () => context.pop(_picked!),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
