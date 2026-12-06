// Shared look meta fields (name/occasion/season/weather/dress_code/notes/
// rating) — used by both the create sheet (Looks list) and the edit screen
// (`/wardrobe/looks/:id/edit`). Item membership is never edited through
// this form — see wardrobe_look_detail_screen.dart for swap/remove/add.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../../core/theme/hoomi_glass.dart';
import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../core/widgets/glass/glass.dart';
import '../../../../../l10n/app_localizations.dart';
import '../wardrobe_planning_labels.dart';

class WardrobeLookMetaFormController {
  WardrobeLookMetaFormController({
    String? name,
    String? occasion,
    String? season,
    String? weather,
    String? dressCode,
    String? notes,
    int? rating,
  }) : nameController = TextEditingController(text: name ?? ''),
       notesController = TextEditingController(text: notes ?? ''),
       occasion = ValueNotifier(occasion),
       season = ValueNotifier(season),
       weather = ValueNotifier(weather),
       dressCode = ValueNotifier(dressCode),
       rating = ValueNotifier(rating ?? 0);

  final TextEditingController nameController;
  final TextEditingController notesController;
  final ValueNotifier<String?> occasion;
  final ValueNotifier<String?> season;
  final ValueNotifier<String?> weather;
  final ValueNotifier<String?> dressCode;
  final ValueNotifier<int> rating;

  bool get isValid => nameController.text.trim().isNotEmpty;

  void dispose() {
    nameController.dispose();
    notesController.dispose();
    occasion.dispose();
    season.dispose();
    weather.dispose();
    dressCode.dispose();
    rating.dispose();
  }
}

class WardrobeLookMetaForm extends StatelessWidget {
  const WardrobeLookMetaForm({
    super.key,
    required this.controller,
    this.autofocusName = false,
  });

  final WardrobeLookMetaFormController controller;

  /// Only the create sheet focuses the name field; on the edit screen the
  /// keyboard would otherwise cover the form the moment it opens.
  final bool autofocusName;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: controller.nameController,
          autofocus: autofocusName,
          textCapitalization: TextCapitalization.sentences,
          maxLength: 120,
          maxLengthEnforcement: MaxLengthEnforcement.enforced,
          decoration: InputDecoration(
            labelText: l10n.wardrobeLookNameLabel,
            counterText: '',
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        ValueListenableBuilder<String?>(
          valueListenable: controller.occasion,
          builder: (context, value, _) => DropdownButtonFormField<String>(
            isExpanded: true,
            initialValue: kWardrobeLookOccasions.contains(value)
                ? value
                : 'any',
            decoration: InputDecoration(
              labelText: l10n.wardrobeLookOccasionLabel,
            ),
            items: [
              for (final option in kWardrobeLookOccasions)
                DropdownMenuItem(
                  value: option,
                  child: Text(
                    wardrobeOccasionLabel(l10n, option),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
            onChanged: (v) => controller.occasion.value = v,
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        ValueListenableBuilder<String?>(
          valueListenable: controller.season,
          builder: (context, value, _) => DropdownButtonFormField<String>(
            isExpanded: true,
            initialValue: kWardrobeLookSeasons.contains(value)
                ? value
                : 'all_season',
            decoration: InputDecoration(
              labelText: l10n.wardrobeLookSeasonLabel,
            ),
            items: [
              for (final option in kWardrobeLookSeasons)
                DropdownMenuItem(
                  value: option,
                  child: Text(
                    wardrobeSeasonLabel(l10n, option),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
            onChanged: (v) => controller.season.value = v,
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        ValueListenableBuilder<String?>(
          valueListenable: controller.weather,
          builder: (context, value, _) => DropdownButtonFormField<String>(
            isExpanded: true,
            initialValue: kWardrobeLookWeathers.contains(value) ? value : 'any',
            decoration: InputDecoration(
              labelText: l10n.wardrobeLookWeatherLabel,
            ),
            items: [
              for (final option in kWardrobeLookWeathers)
                DropdownMenuItem(
                  value: option,
                  child: Text(
                    wardrobeWeatherLabel(l10n, option),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
            onChanged: (v) => controller.weather.value = v,
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        ValueListenableBuilder<String?>(
          valueListenable: controller.dressCode,
          builder: (context, value, _) => DropdownButtonFormField<String>(
            isExpanded: true,
            initialValue: kWardrobeLookDressCodes.contains(value)
                ? value
                : 'none',
            decoration: InputDecoration(
              labelText: l10n.wardrobeLookDressCodeLabel,
            ),
            items: [
              for (final option in kWardrobeLookDressCodes)
                DropdownMenuItem(
                  value: option,
                  child: Text(
                    wardrobeDressCodeLabel(l10n, option),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
            onChanged: (v) => controller.dressCode.value = v,
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        TextField(
          controller: controller.notesController,
          minLines: 1,
          maxLines: 4,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(labelText: l10n.wardrobeLookNotesLabel),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        ValueListenableBuilder<int>(
          valueListenable: controller.rating,
          // Label above the stars (not beside them): at 320 px and large
          // text the label would otherwise be squeezed to one letter a line.
          builder: (context, value, _) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.wardrobeLookRatingLabel,
                style: hText(
                  context,
                  14.5,
                  weight: FontWeight.w800,
                  color: context.glass.ink,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (var star = 1; star <= 5; star++)
                    HIconButton(
                      label: l10n.wardrobeLookRatingStars(star),
                      accent: star <= value,
                      onPressed: () =>
                          controller.rating.value = value == star ? 0 : star,
                      icon: star <= value
                          ? Icons.star_rounded
                          : Icons.star_border_rounded,
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
