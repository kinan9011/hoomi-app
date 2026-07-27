import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../data/supplies_controller.dart';
import 'supplies_one_ui.dart';

class SuppliesSortSheet extends StatefulWidget {
  const SuppliesSortSheet({
    super.key,
    required this.currentKey,
    required this.currentAsc,
  });

  final SuppliesSortKey currentKey;
  final bool currentAsc;

  @override
  State<SuppliesSortSheet> createState() => _SuppliesSortSheetState();
}

class _SuppliesSortSheetState extends State<SuppliesSortSheet> {
  late SuppliesSortKey _selected;
  late bool _ascending;

  @override
  void initState() {
    super.initState();
    _selected = widget.currentKey;
    _ascending = widget.currentAsc;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final viewInsets = MediaQuery.viewInsetsOf(context);

    return SafeArea(
      child: AnimatedPadding(
        duration: SuppliesOneUi.motionDuration(
          context,
          const Duration(milliseconds: 180),
        ),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.only(bottom: viewInsets.bottom),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              SuppliesOneUi.minimumSideMargin,
              8,
              SuppliesOneUi.minimumSideMargin,
              SuppliesOneUi.sectionSpacing,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.sort,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontFamily: 'Roboto',
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 12),
                Flexible(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        RadioGroup<SuppliesSortKey>(
                          groupValue: _selected,
                          onChanged: (value) =>
                              setState(() => _selected = value!),
                          child: Column(
                            children: [
                              for (final key in SuppliesSortKey.values)
                                RadioListTile<SuppliesSortKey>(
                                  value: key,
                                  contentPadding: EdgeInsets.zero,
                                  controlAffinity:
                                      ListTileControlAffinity.leading,
                                  title: Text(
                                    _labelFor(key, l10n),
                                    style: SuppliesOneUi.body(context),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        const Divider(),
                        RadioGroup<bool>(
                          groupValue: _ascending,
                          onChanged: (value) =>
                              setState(() => _ascending = value!),
                          child: Column(
                            children: [
                              RadioListTile<bool>(
                                value: true,
                                contentPadding: EdgeInsets.zero,
                                title: Text(
                                  l10n.foodSortAscending,
                                  style: SuppliesOneUi.body(context),
                                ),
                              ),
                              RadioListTile<bool>(
                                value: false,
                                contentPadding: EdgeInsets.zero,
                                title: Text(
                                  l10n.foodSortDescending,
                                  style: SuppliesOneUi.body(context),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(l10n.commonCancel),
                    ),
                    const SizedBox(width: 8),
                    TextButton(
                      onPressed: () => Navigator.of(
                        context,
                      ).pop((key: _selected, asc: _ascending)),
                      child: Text(l10n.foodFilterApply),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _labelFor(SuppliesSortKey key, AppLocalizations l10n) {
    return switch (key) {
      SuppliesSortKey.name => l10n.name,
      SuppliesSortKey.quantity => l10n.quantity,
      SuppliesSortKey.category => l10n.category,
      SuppliesSortKey.location => l10n.location,
      SuppliesSortKey.expiry => l10n.expiry,
      SuppliesSortKey.price => l10n.price,
    };
  }
}
