import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../items/ui/widgets/items_pagination_footer.dart';
import '../data/templates_controller.dart';
import 'widgets/template_card.dart';
import 'widgets/template_form_sheet.dart';
import '../../../core/routing/adaptive_shell.dart';

class TemplatesScreen extends ConsumerStatefulWidget {
  const TemplatesScreen({super.key});

  @override
  ConsumerState<TemplatesScreen> createState() => _TemplatesScreenState();
}

class _TemplatesScreenState extends ConsumerState<TemplatesScreen> {
  @override
  void initState() {
    super.initState();
    // Trigger initial load after first frame — controller must NOT call load()
    // in its own constructor (per CONTEXT decision D-05).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(templatesControllerProvider.notifier).load();
      }
    });

    // Mutation-error listener: fires a snackbar for each unique mutationError
    // value. Registered here in initState (not build) to prevent duplicate
    // snackbars on widget rebuilds.
    ref.listenManual<TemplatesState>(templatesControllerProvider, (prev, next) {
      if (next.mutationError != null &&
          prev?.mutationError != next.mutationError) {
        final l10n = AppLocalizations.of(context)!;
        final message = next.mutationError is QueuedOfflineException
            ? l10n.savedOfflineWillSync
            : next.mutationError is String
            ? next.mutationError as String
            : l10n.templatesCreateError;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(message)));
      }
    });
  }

  Future<void> _showCreateSheet(BuildContext context) async {
    final result = await TemplateFormSheet.show(context);
    if (!context.mounted) return;
    final queued =
        ref.read(templatesControllerProvider).mutationError
            is QueuedOfflineException;
    if (result == true && !queued) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.templatesCreatedSnackbar),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(templatesControllerProvider);

    return Scaffold(
      // Loading / error / empty states have no sliver bar; keep navigation
      // and the title visible there too.
      appBar: state.templates.isEmpty
          ? AppBar(
              leading: shellLeading(context),
              title: Text(l10n.templatesModule),
            )
          : null,
      body: SafeArea(
        child: NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            if (notification is ScrollEndNotification &&
                notification.metrics.pixels >=
                    notification.metrics.maxScrollExtent - 200) {
              ref.read(templatesControllerProvider.notifier).loadMore();
            }
            return false;
          },
          child: RefreshIndicator(
            onRefresh: () async =>
                ref.read(templatesControllerProvider.notifier).refresh(),
            child: _buildBody(context, state, l10n, colors),
          ),
        ),
      ),
      floatingActionButton:
          state.status == TemplatesLoadStatus.loaded &&
              state.templates.isNotEmpty
          ? FloatingActionButton.extended(
              icon: const Icon(Icons.add_outlined),
              label: Text(l10n.templatesCreateAction),
              onPressed: () => _showCreateSheet(context),
            )
          : null,
    );
  }

  Widget _buildBody(
    BuildContext context,
    TemplatesState state,
    AppLocalizations l10n,
    HoomiColors colors,
  ) {
    // Loading state — initial or loading with no templates yet.
    if ((state.status == TemplatesLoadStatus.initial ||
            state.status == TemplatesLoadStatus.loading) &&
        state.templates.isEmpty) {
      return const LoadingView();
    }

    // Error state — initial load failed.
    if (state.status == TemplatesLoadStatus.failure &&
        state.templates.isEmpty) {
      return ErrorView(
        message: l10n.templatesLoadError,
        onRetry: () => ref.read(templatesControllerProvider.notifier).refresh(),
      );
    }

    // Empty state — loaded but no templates.
    if (state.templates.isEmpty) {
      return Center(
        child: EmptyStateView(
          icon: Icons.copy_all_outlined,
          title: l10n.templatesEmptyTitle,
          subtitle: l10n.templatesEmptyBody,
          action: FilledButton(
            onPressed: () => _showCreateSheet(context),
            child: Text(l10n.templatesCreateAction),
          ),
        ),
      );
    }

    // Loaded state — SliverAppBar + 2-column SliverGrid + pagination footer.
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          leading: shellLeading(context),
          backgroundColor: colors.surface,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          title: Text(
            l10n.templatesModule,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: colors.ink,
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (context, index) =>
                  TemplateCard(template: state.templates[index]),
              childCount: state.templates.length,
            ),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: HoomiSpacing.sm,
              mainAxisSpacing: HoomiSpacing.sm,
              childAspectRatio: 0.85,
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: ItemsPaginationFooter(
            hasMore: state.hasMore,
            isLoadingMore: state.isLoadingMore,
            appendError: state.appendError,
            onLoadMore: () =>
                ref.read(templatesControllerProvider.notifier).loadMore(),
            onRetryLoadMore: () =>
                ref.read(templatesControllerProvider.notifier).loadMore(),
          ),
        ),
      ],
    );
  }
}
