import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LabelSheetState {
  const LabelSheetState({
    this.isLoading = false,
    this.error,
    this.fromId,
    this.toId,
    this.columns = 2,
  });

  final bool isLoading;
  final Object? error;
  final int? fromId;
  final int? toId;
  final int columns;

  LabelSheetState copyWith({
    bool? isLoading,
    Object? error,
    int? fromId,
    int? toId,
    int? columns,
  }) {
    return LabelSheetState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      fromId: fromId ?? this.fromId,
      toId: toId ?? this.toId,
      columns: columns ?? this.columns,
    );
  }
}

final labelSheetControllerProvider =
    StateNotifierProvider<LabelSheetController, LabelSheetState>((ref) {
  return LabelSheetController();
});

class LabelSheetController extends StateNotifier<LabelSheetState> {
  LabelSheetController() : super(const LabelSheetState());

  Future<void> generate(GlobalKey repaintKey) =>
      throw UnimplementedError('stub');

  void setFromId(int? v) => state = state.copyWith(fromId: v);

  void setToId(int? v) => state = state.copyWith(toId: v);

  void setColumns(int v) => state = state.copyWith(columns: v);
}
