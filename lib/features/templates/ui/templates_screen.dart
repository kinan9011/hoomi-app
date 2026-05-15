import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../items/ui/widgets/items_pagination_footer.dart';
import '../data/templates_controller.dart';
import 'widgets/template_card.dart';
import 'widgets/template_form_sheet.dart';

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
    ref.listenManual<TemplatesState>(
      templatesControllerProvider,
      (prev, next) {
        if (next.mutationError != null &&
            prev?.mutationError != next.mutationError) {
          final l10n = AppLocalizations.of(context)!;
          final message = next.mutationError is String
              ? next.mutationError as String
              : l10n.templatesCreateError;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(message)),
          );
        }
      },
    );
  }

  Future<void> _showCreateSheet(BuildContext context) async {
    final result = await TemplateFormSheet.show(context);
    if (!context.mounted) return;
    if (result == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.templatesCreatedSnackbar)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(templatesControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.templatesModule),
      ),
      body: NotificationListener<ScrollNotification>(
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
          child: _buildBody(context, state, l10n),
        ),
      ),
      floatingActionButton:
          state.status == TemplatesLoadStatus.loaded && state.templates.isNotEmpty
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
  ) {
    // Loading state — initial or loading with no templates yet.
    if ((state.status == TemplatesLoadStatus.initial ||
            state.status == TemplatesLoadStatus.loading) &&
        state.templates.isEmpty) {
      return const LoadingView();
    }

    // Error state — initial load failed.
    if (state.status == TemplatesLoadStatus.failure && state.templates.isEmpty) {
      return ErrorView(
        message: l10n.templatesLoadError,
        onRetry: () =>
            ref.read(templatesControllerProvider.notifier).refresh(),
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

    // Loaded state — grid of template cards + pagination footer.
    return ListView(
      children: [
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.all(HoomiSpacing.md),
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 200,
            crossAxisSpacing: HoomiSpacing.sm,
            mainAxisSpacing: HoomiSpacing.sm,
            childAspectRatio: 0.85,
          ),
          itemCount: state.templates.length,
          itemBuilder: (context, index) =>
              TemplateCard(template: state.templates[index]),
        ),
        ItemsPaginationFooter(
          hasMore: state.hasMore,
          isLoadingMore: state.isLoadingMore,
          appendError: state.appendError,
          onLoadMore: () =>
              ref.read(templatesControllerProvider.notifier).loadMore(),
          onRetryLoadMore: () =>
              ref.read(templatesControllerProvider.notifier).loadMore(),
        ),
      ],
    );
  }
}
