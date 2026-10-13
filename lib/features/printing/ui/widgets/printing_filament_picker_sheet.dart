import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/printing_filaments_controller.dart';
import '../../models/printing_models.dart';

/// Modal bottom sheet that lists all filaments with color swatches.
/// Tapping a filament calls [onSelected] with its id and pops the sheet.
class PrintingFilamentPickerSheet extends ConsumerStatefulWidget {
  const PrintingFilamentPickerSheet({
    super.key,
    this.selectedFilamentId,
    required this.onSelected,
  });

  final String? selectedFilamentId;
  final ValueChanged<String> onSelected;

  @override
  ConsumerState<PrintingFilamentPickerSheet> createState() =>
      _PrintingFilamentPickerSheetState();
}

class _PrintingFilamentPickerSheetState
    extends ConsumerState<PrintingFilamentPickerSheet> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final state = ref.watch(printingFilamentsControllerProvider);
    final l10n = AppLocalizations.of(context)!;

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              HoomiSpacing.md,
              HoomiSpacing.md,
              HoomiSpacing.md,
              HoomiSpacing.md,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.printingFilamentPickerTitle,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
          ),
          // Search only pays off once the list no longer fits at a glance.
          if (state.filaments.length > 6)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                HoomiSpacing.md,
                0,
                HoomiSpacing.md,
                HoomiSpacing.md,
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: l10n.printingFilamentPickerSearchHint,
                  prefixIcon: const Icon(Icons.search),
                  isDense: true,
                ),
                onChanged: (v) =>
                    setState(() => _query = v.trim().toLowerCase()),
              ),
            ),
          const Divider(height: 1),
          Flexible(
            child: _buildFilamentList(
              _query.isEmpty
                  ? state.filaments
                  : state.filaments
                        .where(
                          (f) =>
                              f.name.toLowerCase().contains(_query) ||
                              f.material.toLowerCase().contains(_query),
                        )
                        .toList(growable: false),
              colors,
              textTheme,
              l10n,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilamentList(
    List<FilamentOut> filaments,
    HoomiColors colors,
    TextTheme textTheme,
    AppLocalizations l10n,
  ) {
    if (filaments.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: EmptyStateView(
          icon: Icons.category_outlined,
          title: l10n.printingFilamentPickerEmpty,
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      itemCount: filaments.length,
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      itemBuilder: (context, index) {
        final f = filaments[index];
        final isSelected = f.id == widget.selectedFilamentId;

        return InkWell(
          onTap: () {
            widget.onSelected(f.id);
            Navigator.of(context).pop();
          },
          child: Container(
            color: isSelected
                ? colors.primary.withValues(alpha: 0.1)
                : Colors.transparent,
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiSpacing.md,
              vertical: HoomiSpacing.sm,
            ),
            child: Row(
              children: [
                _ColorSwatch(
                  colorHex: f.colors.isNotEmpty ? f.colors.first : '',
                  colors: colors,
                ),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        f.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodyLarge?.copyWith(
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.w500,
                          color: isSelected ? colors.primary : colors.ink,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        f.material,
                        style: textTheme.bodyMedium?.copyWith(
                          color: isSelected
                              ? colors.primary.withValues(alpha: 0.8)
                              : colors.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                if (isSelected) Icon(Icons.check_circle, color: colors.primary),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ColorSwatch extends StatelessWidget {
  const _ColorSwatch({required this.colorHex, required this.colors});

  final String colorHex;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    // WR-01: Robust hex color parsing — handles no-# prefix, 6 and 8 char forms.
    Color swatchColor = colors.inkMuted;
    if (colorHex.isNotEmpty) {
      final h = colorHex.trim().startsWith('#')
          ? colorHex.trim().substring(1)
          : colorHex.trim();
      if (h.length == 6 || h.length == 8) {
        try {
          swatchColor = Color(int.parse(h.length == 6 ? 'FF$h' : h, radix: 16));
        } catch (_) {
          swatchColor = colors.inkMuted;
        }
      }
    }

    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: swatchColor,
        shape: BoxShape.circle,
        border: Border.all(
          color: colors.hairline.withValues(alpha: 0.5),
          width: 1,
        ),
      ),
    );
  }
}
