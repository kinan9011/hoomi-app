import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/shopping_detail_controller.dart';
import '../../models/shopping_models.dart';

/// One-line quick add: type a name, press enter, keep typing.
///
/// Adding a name that is already on the list (and not yet checked) bumps
/// that item's quantity instead of creating a duplicate row.
class ShoppingDetailInlineAdd extends ConsumerStatefulWidget {
  const ShoppingDetailInlineAdd({super.key, required this.listId});

  final String listId;

  @override
  ConsumerState<ShoppingDetailInlineAdd> createState() =>
      _ShoppingDetailInlineAddState();
}

class _ShoppingDetailInlineAddState
    extends ConsumerState<ShoppingDetailInlineAdd> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();
  String? _errorText;
  bool _submitting = false;

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _add() async {
    if (_submitting) return;
    final l10n = AppLocalizations.of(context)!;
    final name = _controller.text.trim();
    if (name.isEmpty) {
      setState(() => _errorText = l10n.shoppingItemNameRequired);
      _focusNode.requestFocus();
      return;
    }

    final provider = shoppingDetailControllerProvider(widget.listId);
    final detail = ref.read(provider);
    final notifier = ref.read(provider.notifier);
    final duplicate = findOpenShoppingDuplicate(detail.items, name);

    setState(() {
      _submitting = true;
      _errorText = null;
    });

    final bool ok;
    if (duplicate != null) {
      final quantity = duplicate.quantity + 1;
      ok = await notifier.updateItem(
        duplicate.id,
        shoppingItemUpdateFrom(duplicate).copyWith(quantity: quantity),
      );
      if (ok && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n.shoppingItemQuantityBumped(duplicate.name, quantity),
            ),
          ),
        );
      }
    } else {
      final defaultCategory = detail.list?.defaultCategory;
      ok = await notifier.addItem(
        ShoppingItemCreate(
          name: name,
          quantity: 1,
          unit: PantryUnit.piece.toJson(),
          category: defaultCategory == 'supplies' ? 'supplies' : 'food',
        ),
      );
    }

    if (!mounted) return;
    setState(() {
      _submitting = false;
      if (!ok) _errorText = l10n.shoppingItemAddFailure;
    });
    if (ok) _controller.clear();
    _focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    // A TextField styled like HField: HField has no maxLength / error text.
    final field = Container(
      constraints: const BoxConstraints(minHeight: 52),
      padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 0),
      decoration: BoxDecoration(
        color: g.field,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: _errorText == null ? g.hair : g.danger.fg),
      ),
      child: Row(
        children: [
          Icon(Icons.add_rounded, size: 22, color: g.inkMuted),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: _controller,
              focusNode: _focusNode,
              maxLength: 255,
              textCapitalization: TextCapitalization.sentences,
              textInputAction: TextInputAction.done,
              style: hText(context, 16),
              cursorColor: g.accent,
              decoration: InputDecoration(
                isDense: true,
                filled: false,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
                counterText: '',
                hintText: l10n.shoppingInlineAddHint,
                hintStyle: hText(
                  context,
                  16,
                  color: g.ink.withValues(alpha: 0.55),
                ),
              ),
              onChanged: (_) {
                if (_errorText != null) setState(() => _errorText = null);
              },
              onSubmitted: (_) => _add(),
            ),
          ),
        ],
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(child: field),
            const SizedBox(width: 8),
            HButton(
              label: l10n.shoppingInlineAddTooltip,
              onPressed: _submitting ? null : _add,
            ),
          ],
        ),
        if (_errorText != null)
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 6, 16, 0),
            child: Row(
              children: [
                Icon(Icons.error_rounded, size: 18, color: g.danger.fg),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    _errorText!,
                    style: hText(
                      context,
                      13.5,
                      weight: FontWeight.w600,
                      color: g.danger.fg,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// The unchecked item called [name] (case-insensitive), if any. A checked
/// item with the same name does not count: buying it again is intended.
ShoppingItemOut? findOpenShoppingDuplicate(
  List<ShoppingItemOut> items,
  String name, {
  String? exceptId,
}) {
  final needle = name.trim().toLowerCase();
  if (needle.isEmpty) return null;
  for (final item in items) {
    if (item.checked || item.id == exceptId) continue;
    if (item.name.trim().toLowerCase() == needle) return item;
  }
  return null;
}
