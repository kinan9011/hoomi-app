import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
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
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final state = ref.watch(printingFilamentsControllerProvider);

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: HoomiSpacing.lg,
          right: HoomiSpacing.lg,
          top: HoomiSpacing.lg,
          bottom: MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.md,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 32,
                height: 4,
                decoration: BoxDecoration(
                  color: colors.surfaceAlt,
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              'Select Material',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            SizedBox(
              height: 280,
              child: _buildFilamentList(state.filaments, colors, textTheme),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilamentList(
    List<FilamentOut> filaments,
    HoomiColors colors,
    TextTheme textTheme,
  ) {
    if (filaments.isEmpty) {
      return Center(
        child: Text(
          'No materials found',
          style: textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
        ),
      );
    }

    return ListView.builder(
      itemCount: filaments.length,
      itemBuilder: (context, index) {
        final f = filaments[index];
        return ListTile(
          dense: true,
          leading: _ColorSwatch(colorHex: f.colors.isNotEmpty ? f.colors.first : '', colors: colors),
          title: Text(f.name),
          subtitle: Text(f.material),
          selected: f.id == widget.selectedFilamentId,
          onTap: () {
            widget.onSelected(f.id);
            Navigator.of(context).pop();
          },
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
          swatchColor = Color(
              int.parse(h.length == 6 ? 'FF$h' : h, radix: 16));
        } catch (_) {
          swatchColor = colors.inkMuted;
        }
      }
    }

    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        color: swatchColor,
        shape: BoxShape.circle,
      ),
    );
  }
}
