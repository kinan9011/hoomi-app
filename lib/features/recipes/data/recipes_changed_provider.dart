import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Bumped after every successful recipe mutation made in this app (create,
/// edit, delete, favorite, photos, tags, ingredients, steps, links).
///
/// The `recipe.mutation` WebSocket event also refreshes the list, but it is
/// missed while offline or disconnected; this counter refreshes the shared
/// recipe list right after the user's own edits regardless.
final recipesChangedProvider = StateProvider<int>((ref) => 0);

/// Signals [recipesChangedProvider] from a provider body or widget.
void notifyRecipesChanged(Ref ref) {
  ref.read(recipesChangedProvider.notifier).state++;
}
