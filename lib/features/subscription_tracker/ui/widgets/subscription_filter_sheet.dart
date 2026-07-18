import 'package:flutter/material.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';

class SubscriptionFilterSheet extends StatefulWidget {
  const SubscriptionFilterSheet({
    super.key,
    required this.initialCategory,
    required this.initialActive,
    required this.initialPausedOnly,
    this.initialFrom,
    this.initialTo,
    this.showDateRange = false,
    required this.onApply,
  });

  final String? initialCategory;
  final bool? initialActive;
  final bool initialPausedOnly;
  final DateTime? initialFrom;
  final DateTime? initialTo;
  final bool showDateRange;
  final void Function({
    String? category,
    bool? active,
    bool? pausedOnly,
    DateTime? from,
    DateTime? to,
  }) onApply;

  @override
  State<SubscriptionFilterSheet> createState() => _SubscriptionFilterSheetState();
}

class _SubscriptionFilterSheetState extends State<SubscriptionFilterSheet> {
  String? _category;
  
  /// null = all, true = active, false = cancelled
  bool? _active;
  bool _pausedOnly = false;
  DateTime? _from;
  DateTime? _to;

  static const _categoryValues = [
    'streaming',
    'software',
    'utilities',
    'insurance',
    'fitness',
    'other',
  ];

  @override
  void initState() {
    super.initState();
    _category = widget.initialCategory;
    _active = widget.initialActive;
    _pausedOnly = widget.initialPausedOnly;
    _from = widget.initialFrom;
    _to = widget.initialTo;
  }

  String _statusKey() {
    if (_pausedOnly) return 'paused';
    if (_active == null) return 'all';
    return _active! ? 'active' : 'cancelled';
  }

  void _setStatus(String status) {
    setState(() {
      switch (status) {
        case 'active':
          _active = true;
          _pausedOnly = false;
        case 'cancelled':
          _active = false;
          _pausedOnly = false;
        case 'paused':
          _active = null;
          _pausedOnly = true;
        default:
          _active = null;
          _pausedOnly = false;
      }
    });
  }

  String _statusLabel(String status, AppLocalizations l10n) {
    switch (status) {
      case 'all': return l10n.subTrackerFilterAll;
      case 'active': return l10n.subTrackerFilterActive;
      case 'paused': return l10n.subTrackerFilterPaused;
      case 'cancelled': return l10n.subTrackerFilterCancelled;
      default: return status;
    }
  }

  String _categoryLabel(String category, AppLocalizations l10n) {
    switch (category) {
      case 'streaming': return l10n.subTrackerCategoryStreaming;
      case 'software': return l10n.subTrackerCategorySoftware;
      case 'utilities': return l10n.subTrackerCategoryUtilities;
      case 'insurance': return l10n.subTrackerCategoryInsurance;
      case 'fitness': return l10n.subTrackerCategoryFitness;
      case 'other': return l10n.subTrackerCategoryOther;
      default: return category;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.subTrackerFilterTooltip,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _category = null;
                      _active = null;
                      _pausedOnly = false;
                      _from = null;
                      _to = null;
                    });
                  },
                  child: Text(l10n.subTrackerClearFilters),
                ),
              ],
            ),
            if (widget.showDateRange) ...[
              const SizedBox(height: HoomiSpacing.md),
              Text(
                'Custom Date Range', // TODO: localize
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: _from ?? DateTime.now(),
                          firstDate: DateTime(2000),
                          lastDate: DateTime(2100),
                        );
                        if (picked != null) {
                          setState(() => _from = picked);
                        }
                      },
                      child: Text(_from == null
                          ? 'Select Start'
                          : '${_from!.year}-${_from!.month.toString().padLeft(2, '0')}-${_from!.day.toString().padLeft(2, '0')}'),
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.md),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: _to ?? DateTime.now(),
                          firstDate: DateTime(2000),
                          lastDate: DateTime(2100),
                        );
                        if (picked != null) {
                          setState(() => _to = picked);
                        }
                      },
                      child: Text(_to == null
                          ? 'Select End'
                          : '${_to!.year}-${_to!.month.toString().padLeft(2, '0')}-${_to!.day.toString().padLeft(2, '0')}'),
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.subTrackerFilterByStatus,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Wrap(
              spacing: HoomiSpacing.xs,
              runSpacing: HoomiSpacing.xs,
              children: ['all', 'active', 'paused', 'cancelled'].map((status) {
                final isSelected = _statusKey() == status;
                return FilterChip(
                  selected: isSelected,
                  showCheckmark: false,
                  label: Text(_statusLabel(status, l10n)),
                  onSelected: (_) => _setStatus(status),
                  selectedColor: colors.accent,
                  backgroundColor: colors.surface,
                  labelStyle: TextStyle(
                    color: isSelected ? colors.accentInk : colors.ink,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
                    side: BorderSide(
                      color: isSelected ? colors.accent : colors.hairlineSoft,
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: HoomiSpacing.lg),
            Text(
              l10n.subTrackerFilterByCategory,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Wrap(
              spacing: HoomiSpacing.xs,
              runSpacing: HoomiSpacing.xs,
              children: _categoryValues.map((cat) {
                final isSelected = _category == cat;
                return FilterChip(
                  selected: isSelected,
                  showCheckmark: false,
                  label: Text(_categoryLabel(cat, l10n)),
                  onSelected: (_) => setState(() => _category = isSelected ? null : cat),
                  selectedColor: colors.accent,
                  backgroundColor: colors.surface,
                  labelStyle: TextStyle(
                    color: isSelected ? colors.accentInk : colors.ink,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
                    side: BorderSide(
                      color: isSelected ? colors.accent : colors.hairlineSoft,
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: HoomiSpacing.xl2),
            FilledButton(
              onPressed: () {
                widget.onApply(
                  category: _category,
                  active: _active,
                  pausedOnly: _pausedOnly,
                  from: _from,
                  to: _to,
                );
                Navigator.pop(context);
              },
              child: const Text('Apply'), // TODO: Localize Apply
            ),
          ],
        ),
      ),
    );
  }
}
