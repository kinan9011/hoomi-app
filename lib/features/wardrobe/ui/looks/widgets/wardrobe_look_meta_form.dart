// Shared look meta fields (name/occasion/season/weather/dress_code/notes/
// rating) — used by both the create sheet (Looks list) and the edit screen
// (`/wardrobe/looks/:id/edit`). Item membership is never edited through
// this form — see wardrobe_look_detail_screen.dart for swap/remove/add.

import 'package:flutter/material.dart';

import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../items/wardrobe_item_format.dart';

const List<String> kWardrobeLookOccasions = [
  'any',
  'casual',
  'work',
  'formal',
  'athletic',
  'loungewear',
  'outdoor',
  'wedding',
  'funeral',
  'date',
  'party',
  'travel',
];
const List<String> kWardrobeLookSeasons = [
  'all_season',
  'spring',
  'summer',
  'autumn',
  'winter',
];
const List<String> kWardrobeLookWeathers = [
  'any',
  'hot',
  'warm',
  'mild',
  'cool',
  'cold',
  'rainy',
  'snowy',
];
const List<String> kWardrobeLookDressCodes = [
  'none',
  'business',
  'business_casual',
  'smart_casual',
  'casual',
  'black_tie',
  'cocktail',
  'costume',
  'activewear',
];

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
  const WardrobeLookMetaForm({super.key, required this.controller});

  final WardrobeLookMetaFormController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: controller.nameController,
          autofocus: true,
          decoration: InputDecoration(labelText: l10n.wardrobeLookNameLabel),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        ValueListenableBuilder<String?>(
          valueListenable: controller.occasion,
          builder: (context, value, _) => DropdownButtonFormField<String>(
            initialValue: value ?? 'any',
            decoration: InputDecoration(
              labelText: l10n.wardrobeLookOccasionLabel,
            ),
            items: [
              for (final option in kWardrobeLookOccasions)
                DropdownMenuItem(
                  value: option,
                  child: Text(formatWardrobeEnumValue(option)),
                ),
            ],
            onChanged: (v) => controller.occasion.value = v,
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        ValueListenableBuilder<String?>(
          valueListenable: controller.season,
          builder: (context, value, _) => DropdownButtonFormField<String>(
            initialValue: value ?? 'all_season',
            decoration: InputDecoration(
              labelText: l10n.wardrobeLookSeasonLabel,
            ),
            items: [
              for (final option in kWardrobeLookSeasons)
                DropdownMenuItem(
                  value: option,
                  child: Text(formatWardrobeEnumValue(option)),
                ),
            ],
            onChanged: (v) => controller.season.value = v,
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        ValueListenableBuilder<String?>(
          valueListenable: controller.weather,
          builder: (context, value, _) => DropdownButtonFormField<String>(
            initialValue: value ?? 'any',
            decoration: InputDecoration(
              labelText: l10n.wardrobeLookWeatherLabel,
            ),
            items: [
              for (final option in kWardrobeLookWeathers)
                DropdownMenuItem(
                  value: option,
                  child: Text(formatWardrobeEnumValue(option)),
                ),
            ],
            onChanged: (v) => controller.weather.value = v,
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        ValueListenableBuilder<String?>(
          valueListenable: controller.dressCode,
          builder: (context, value, _) => DropdownButtonFormField<String>(
            initialValue: value ?? 'none',
            decoration: InputDecoration(
              labelText: l10n.wardrobeLookDressCodeLabel,
            ),
            items: [
              for (final option in kWardrobeLookDressCodes)
                DropdownMenuItem(
                  value: option,
                  child: Text(formatWardrobeEnumValue(option)),
                ),
            ],
            onChanged: (v) => controller.dressCode.value = v,
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        TextField(
          controller: controller.notesController,
          minLines: 1,
          maxLines: 3,
          decoration: InputDecoration(labelText: l10n.wardrobeLookNotesLabel),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        ValueListenableBuilder<int>(
          valueListenable: controller.rating,
          builder: (context, value, _) => Row(
            children: [
              Expanded(child: Text(l10n.wardrobeLookRatingLabel)),
              for (var star = 1; star <= 5; star++)
                IconButton(
                  onPressed: () =>
                      controller.rating.value = value == star ? 0 : star,
                  icon: Icon(star <= value ? Icons.star : Icons.star_border),
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
        ),
      ],
    );
  }
}
