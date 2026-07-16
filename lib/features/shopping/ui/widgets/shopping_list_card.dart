import 'package:flutter/material.dart';
import '../../models/shopping_models.dart';

class ShoppingListCard extends StatelessWidget {
  const ShoppingListCard({
    super.key,
    required this.list,
    this.onTap,
  });
  final ShoppingListOut list;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
