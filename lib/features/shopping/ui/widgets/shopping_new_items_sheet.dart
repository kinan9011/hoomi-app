import 'package:flutter/material.dart';
import '../../models/shopping_models.dart';

class ShoppingNewItemsSheet extends StatelessWidget {
  const ShoppingNewItemsSheet({
    super.key,
    required this.listId,
    required this.items,
  });
  final String listId;
  final List<ShoppingItemOut> items;

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
