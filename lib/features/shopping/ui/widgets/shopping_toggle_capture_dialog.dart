import 'package:flutter/material.dart';
import '../../models/shopping_models.dart';

class ShoppingToggleCaptureDialog extends StatelessWidget {
  const ShoppingToggleCaptureDialog({
    super.key,
    required this.listId,
    required this.item,
  });
  final String listId;
  final ShoppingItemOut item;

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
