import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/supplies_controller.dart';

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
  late bool _asc;

  @override
  void initState() {
    super.initState();
    _selected = widget.currentKey;
    _asc = widget.currentAsc;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final viewInsets = MediaQuery.viewInsetsOf(context);

    return SafeArea(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(
            HoomiSpacing.md,
            HoomiSpacing.sm,
            HoomiSpacing.md,
            viewInsets.bottom + HoomiSpacing.md,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const _SheetHandle(),
              const SizedBox(height: HoomiSpacing.md),
              Text(l10n.sort, style: theme.textTheme.headlineSmall),
              const SizedBox(height: HoomiSpacing.sm),
              Flexible(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      for (final key in SuppliesSortKey.values)
                        RadioListTile<SuppliesSortKey>(
                          value: key,
                          groupValue: _selected,
                          onChanged: (value) {
                            if (value == null) return;
                            setState(() => _selected = value);
                          },
                          title: Text(_labelFor(key, l10n)),
                          contentPadding: EdgeInsets.zero,
                          controlAffinity: ListTileControlAffinity.leading,
                        ),
                      const Divider(),
                      RadioListTile<bool>(
                        value: true,
                        groupValue: _asc,
                        onChanged: (value) {
                          if (value == null) return;
                          setState(() => _asc = value);
                        },
                        title: Text(l10n.foodSortAscending),
                        contentPadding: EdgeInsets.zero,
                      ),
                      RadioListTile<bool>(
                        value: false,
                        groupValue: _asc,
                        onChanged: (value) {
                          if (value == null) return;
                          setState(() => _asc = value);
                        },
                        title: Text(l10n.foodSortDescending),
                        contentPadding: EdgeInsets.zero,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              LayoutBuilder(
                builder: (context, constraints) {
                  final stackActions = constraints.maxWidth < 360;
                  final cancel = OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(l10n.commonCancel),
                  );
                  final apply = FilledButton(
                    onPressed: () => Navigator.pop(
                      context,
                      (key: _selected, asc: _asc),
                    ),
                    child: Text(l10n.foodFilterApply),
                  );

                  if (stackActions) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        apply,
                        const SizedBox(height: HoomiSpacing.sm),
                        cancel,
                      ],
                    );
                  }

                  return Row(
                    children: [
                      Expanded(child: cancel),
                      const SizedBox(width: HoomiSpacing.sm),
                      Expanded(child: apply),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _labelFor(SuppliesSortKey key, AppLocalizations l10n) {
    switch (key) {
      case SuppliesSortKey.name:
        return l10n.name;
      case SuppliesSortKey.quantity:
        return l10n.quantity;
      case SuppliesSortKey.category:
        return l10n.category;
      case SuppliesSortKey.location:
        return l10n.location;
      case SuppliesSortKey.expiry:
        return l10n.expiry;
      case SuppliesSortKey.price:
        return l10n.price;
    }
  }
}

class _SheetHandle extends StatelessWidget {
  const _SheetHandle();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 32,
        height: 4,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.outlineVariant,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
        ),
      ),
    );
  }
}
