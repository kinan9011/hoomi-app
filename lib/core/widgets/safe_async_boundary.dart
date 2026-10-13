import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

/// Wraps a [FutureBuilder] / [StreamBuilder] child to surface a friendly
/// error UI when the async snapshot fails or has no data. Prevents the
/// red-screen crash for non-critical async UI (e.g. optional side panels,
/// badge counts, decorative data fetches).
///
/// Phase 124 SC2: every async UI call wrapped in error boundary.
class SafeAsyncBoundary<T> extends StatelessWidget {
  const SafeAsyncBoundary({
    super.key,
    required this.snapshot,
    required this.builder,
    this.onError,
    this.errorBuilder,
    this.loadingBuilder,
    this.emptyBuilder,
  });

  final AsyncSnapshot<T> snapshot;
  final Widget Function(BuildContext context, T data) builder;
  final void Function(Object error, StackTrace? stack)? onError;
  final WidgetBuilder? errorBuilder;
  final WidgetBuilder? loadingBuilder;
  final WidgetBuilder? emptyBuilder;

  @override
  Widget build(BuildContext context) {
    if (snapshot.hasError) {
      onError?.call(snapshot.error!, snapshot.stackTrace);
      return errorBuilder?.call(context) ?? const _DefaultError();
    }

    switch (snapshot.connectionState) {
      case ConnectionState.none:
      case ConnectionState.waiting:
      case ConnectionState.active:
        if (snapshot.hasData) break;
        return loadingBuilder?.call(context) ??
            const Center(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            );
      case ConnectionState.done:
        if (!snapshot.hasData || _isEmpty(snapshot.data)) {
          return emptyBuilder?.call(context) ?? const SizedBox.shrink();
        }
    }

    return builder(context, snapshot.data as T);
  }

  bool _isEmpty(T? data) {
    if (data == null) return true;
    if (data is Iterable && data.isEmpty) return true;
    if (data is Map && data.isEmpty) return true;
    if (data is String && data.isEmpty) return true;
    return false;
  }
}

class _DefaultError extends StatelessWidget {
  const _DefaultError();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Semantics(
      container: true,
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: colorScheme.errorContainer,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(
              Icons.error_outline,
              color: colorScheme.onErrorContainer,
              size: 20,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                // The raw error is never shown (it may hold URLs or server
                // details); callers wanting specifics pass [errorBuilder].
                AppLocalizations.of(context)?.safeAsyncSectionLoadFailed ??
                    "Couldn't load this section.",
                style: TextStyle(color: colorScheme.onErrorContainer),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
