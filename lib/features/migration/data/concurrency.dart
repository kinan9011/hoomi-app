/// Runs [task] over [items] with at most [limit] in flight, keeping result
/// order. [task] must not throw (wrap failures into the result): the first
/// uncaught error is rethrown after the in-flight tasks settle.
Future<List<R>> mapConcurrent<T, R>(
  List<T> items,
  int limit,
  Future<R> Function(T item, int index) task,
) async {
  final results = List<R?>.filled(items.length, null);
  var next = 0;
  Object? failure;
  StackTrace? failureTrace;
  Future<void> worker() async {
    while (failure == null) {
      final i = next++;
      if (i >= items.length) return;
      try {
        results[i] = await task(items[i], i);
      } catch (e, st) {
        failure ??= e;
        failureTrace ??= st;
      }
    }
  }

  final workers = limit < 1 ? 1 : (limit > items.length ? items.length : limit);
  await Future.wait([for (var i = 0; i < workers; i++) worker()]);
  if (failure != null) {
    Error.throwWithStackTrace(failure!, failureTrace ?? StackTrace.current);
  }
  return [for (final r in results) r as R];
}
