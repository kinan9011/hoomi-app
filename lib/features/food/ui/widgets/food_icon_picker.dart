import 'package:flutter/material.dart';

class FoodIconPicker extends StatelessWidget {
  const FoodIconPicker({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final String value;
  final ValueChanged<String> onChanged;

  static const List<String> _icons = [
    '\u{1F34E}', // red apple
    '\u{1F34C}', // banana
    '\u{1F34A}', // orange
    '\u{1F347}', // grapes
    '\u{1F350}', // pear
    '\u{1F351}', // peach
    '\u{1F353}', // strawberry
    '\u{1F352}', // cherries
    '\u{1F34D}', // pineapple
    '\u{1F96D}', // kiwi
    '\u{1F349}', // watermelon
    '\u{1F34B}', // lemon
    '\u{1F95F}', // egg
    '\u{1F9C5}', // onion
    '\u{1F955}', // carrot
    '\u{1F9C4}', // garlic
    '\u{1F344}', // mushroom
    '\u{1F33D}', // ear of corn
    '\u{1F345}', // tomato
    '\u{1F346}', // eggplant
    '\u{1F33E}', // soybean
    '\u{1F954}', // potato
    '\u{1F35E}', // bread
    '\u{1F356}', // meat on bone
    '\u{1F357}', // poultry leg
    '\u{1F354}', // hamburger
    '\u{1F35F}', // fries
    '\u{1F355}', // pizza
    '\u{1F37F}', // popcorn
    '\u{1F363}', // sushi
    '\u{1F35A}', // cooked rice
    '\u{1F37C}', // baby bottle
    '\u{1F95A}', // egg in shell
    '\u{1F373}', // cooking
    '\u{1F37D}', // fork+knife+plate
    '\u{1F969}', // cut of meat
    '\u{1F953}', // bacon
    '\u{1F952}', // cucumber
    '\u{1F951}', // avocado
    '\u{1F96C}', // leafy green
    '\u{1F95E}', // pancake
    '\u{1F9C0}', // cheese wedge
    '\u{1F36F}', // honey
    '\u{1F36A}', // cookie
    '\u{1F370}', // cake
    '\u{1F36E}', // custard
    '\u{1F36D}', // lollipop
    '\u{1F36C}', // candy
    '\u{1F36B}', // chocolate
    '\u{1F37A}', // beer
    '\u{1F375}', // tea
    '\u{2615}', // hot beverage
    '\u{1F964}', // beverage cup
    '\u{1F95B}', // glass of milk
    '\u{1F9C3}', // beverage can
    '\u{1F9C9}', // mate
    '\u{1F9CB}', // ice
    '\u{1F366}', // soft ice cream
    '\u{1F367}', // shaved ice
    '\u{1F368}', // ice cream
    '\u{1F369}', // doughnut
    '\u{1F382}', // birthday cake
    '\u{1F371}', // bento
  ];

  @override
  Widget build(BuildContext context) {
    final hasValue = value.isNotEmpty;
    return InkWell(
      onTap: () => _show(context),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 56,
        height: 56,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: hasValue
              ? Theme.of(context).colorScheme.surfaceContainerHighest
              : Theme.of(context).colorScheme.surface,
          border: Border.all(color: Theme.of(context).dividerColor),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          hasValue ? value : '\u{1F37D}',
          style: const TextStyle(fontSize: 28),
        ),
      ),
    );
  }

  Future<void> _show(BuildContext context) async {
    final picked = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => _IconGrid(
        icons: _icons,
        selected: value,
      ),
    );
    if (picked != null) {
      onChanged(picked);
    }
  }
}

class _IconGrid extends StatelessWidget {
  const _IconGrid({required this.icons, required this.selected});

  final List<String> icons;
  final String selected;

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      builder: (context, controller) => GridView.builder(
        controller: controller,
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 6,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
        ),
        itemCount: icons.length + 1,
        itemBuilder: (_, i) {
          if (i == 0) {
            return InkWell(
              onTap: () => Navigator.of(context).pop(''),
              borderRadius: BorderRadius.circular(12),
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border.all(color: Theme.of(context).dividerColor),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.block, size: 24),
              ),
            );
          }
          final emoji = icons[i - 1];
          final isSelected = emoji == selected;
          return InkWell(
            onTap: () => Navigator.of(context).pop(emoji),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected
                    ? Theme.of(context).colorScheme.primaryContainer
                    : null,
                border: Border.all(
                  color: isSelected
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).dividerColor,
                  width: isSelected ? 2 : 1,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(emoji, style: const TextStyle(fontSize: 28)),
            ),
          );
        },
      ),
    );
  }
}