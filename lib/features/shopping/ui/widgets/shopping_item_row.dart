import 'package:flutter/material.dart';
import '../../models/shopping_models.dart';

class ShoppingItemRow extends StatelessWidget {
  const ShoppingItemRow({
    super.key,
    required this.item,
    required this.listId,
    this.onChanged,
  });
  final ShoppingItemOut item;
  final String listId;
  final VoidCallback? onChanged;

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
