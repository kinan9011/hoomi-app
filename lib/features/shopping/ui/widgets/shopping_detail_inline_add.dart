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
    final lines = parseShoppingLines(_controller.text);
    if (lines.isEmpty) {
      setState(() => _errorText = l10n.shoppingItemNameRequired);
      _focusNode.requestFocus();
      return;
    }

    setState(() {
      _submitting = true;
      _errorText = null;
    });

    final messenger = ScaffoldMessenger.of(context);
    final single = lines.length == 1;
    // ponytail: sequential calls, no bulk endpoint; fine for tens of lines.
    final failed = <String>[];
    var added = 0;
    for (final line in lines) {
      final ok = await _addOne(
        line.name,
        line.quantity,
        messenger,
        l10n,
        single,
      );
      if (!mounted) return;
      if (ok) {
        added++;
      } else {
        failed.add(
          line.quantity > 1 ? '${line.quantity}x ${line.name}' : line.name,
        );
      }
    }

    if (!single && added > 0) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.shoppingItemsAdded(added))),
      );
    }
    setState(() {
      _submitting = false;
      if (failed.isNotEmpty) _errorText = l10n.shoppingItemAddFailure;
    });
    // Keep only the lines that failed so a retry does not duplicate the rest.
    _controller.text = failed.join('\n');
    _focusNode.requestFocus();
  }

  /// Adds [name] x [quantity], or bumps the open item of the same name.
  /// Reads the list state fresh so repeated names inside one paste bump.
  Future<bool> _addOne(
    String name,
    int quantity,
    ScaffoldMessengerState messenger,
    AppLocalizations l10n,
    bool announceBump,
  ) async {
    final provider = shoppingDetailControllerProvider(widget.listId);
    final detail = ref.read(provider);
    final notifier = ref.read(provider.notifier);
    final duplicate = findOpenShoppingDuplicate(detail.items, name);

    if (duplicate != null) {
      final bumped = duplicate.quantity + quantity;
      final ok = await notifier.updateItem(
        duplicate.id,
        shoppingItemUpdateFrom(duplicate).copyWith(quantity: bumped),
      );
      if (ok && announceBump && mounted) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              l10n.shoppingItemQuantityBumped(duplicate.name, bumped),
            ),
          ),
        );
      }
      return ok;
    }
    final defaultCategory = detail.list?.defaultCategory;
    return notifier.addItem(
      ShoppingItemCreate(
        name: name,
        quantity: quantity,
        unit: PantryUnit.piece.toJson(),
        category: defaultCategory == 'supplies' ? 'supplies' : 'food',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final lineCount = parseShoppingLines(_controller.text).length;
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
              // Multi-line so a pasted list keeps its newlines; the done
              // action still submits instead of typing one.
              minLines: 1,
              maxLines: 4,
              keyboardType: TextInputType.text,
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
              onChanged: (_) => setState(() => _errorText = null),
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
              label: lineCount > 1
                  ? l10n.shoppingInlineAddCount(lineCount)
                  : l10n.shoppingInlineAddTooltip,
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

final _bullet = RegExp(r'^(?:[-*•·]|\d+[.)]|\[[ xX]?\])\s*');
final _leadingQty = RegExp(r'^(\d+)\s*[x×]?\s+(.+)$');
final _trailingQty = RegExp(r'^(.+?)\s+[x×]\s*(\d+)$');

/// One item per non-empty line. Strips bullets / numbering / checkboxes and
/// reads "2x Bread", "2 Bread" or "Bread x2" as a quantity (default 1).
// ponytail: no comma split, no unit parsing ("500g" stays in the name).
List<({String name, int quantity})> parseShoppingLines(String text) {
  final out = <({String name, int quantity})>[];
  for (final raw in text.split(RegExp(r'\r?\n'))) {
    var line = raw.trim().replaceFirst(_bullet, '').trim();
    var quantity = 1;
    final lead = _leadingQty.firstMatch(line);
    final trail = _trailingQty.firstMatch(line);
    if (lead != null) {
      quantity = int.parse(lead[1]!);
      line = lead[2]!.trim();
    } else if (trail != null) {
      quantity = int.parse(trail[2]!);
      line = trail[1]!.trim();
    }
    if (line.isEmpty) continue;
    out.add((
      name: line.length > 255 ? line.substring(0, 255) : line,
      quantity: quantity < 1 ? 1 : quantity,
    ));
  }
  return out;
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
