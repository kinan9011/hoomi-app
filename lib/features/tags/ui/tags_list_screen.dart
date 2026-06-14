import 'package:flutter/material.dart';
import '../../../l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../data/tags_repository.dart';
import '../models/tag_models.dart';

final _tagsProvider = FutureProvider<List<InventoryTag>>(
  (ref) => ref.read(tagsRepositoryProvider).fetchTags(),
);

class TagsListScreen extends ConsumerWidget {
  const TagsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tagsAsync = ref.watch(_tagsProvider);
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    return Scaffold(
      backgroundColor: colors.bg,
      appBar: AppBar(
        title: const Text('Tags'),
        backgroundColor: colors.bg,
      ),
      body: tagsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text(AppLocalizations.of(context)!.couldNotLoadTags)),
        data: (tags) => ListView.separated(
          itemCount: tags.length,
          separatorBuilder: (_, i) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final tag = tags[index];
            final tagColor = _parseTagColor(tag.color);
            return ListTile(
              leading: CircleAvatar(
                backgroundColor: tagColor,
                radius: 12,
              ),
              title: Text(
                tag.name,
                style: theme.textTheme.bodyLarge,
              ),
              subtitle: Text('${tag.itemCount ?? 0} items'),
              onTap: () => context.push('/tags/${tag.id}'),
            );
          },
        ),
      ),
    );
  }

  Color _parseTagColor(String hex) {
    if (hex.isEmpty) return const Color(0xFF9E9E9E);
    final value = int.tryParse(hex.replaceFirst('#', '0xFF'));
    return value != null ? Color(value) : const Color(0xFF9E9E9E);
  }
}
