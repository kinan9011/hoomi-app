import 'package:flutter/material.dart';
import '../../models/shopping_models.dart';

class ShoppingStoreCard extends StatelessWidget {
  const ShoppingStoreCard({
    super.key,
    required this.store,
    this.onTap,
  });
  final StoreOut store;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
