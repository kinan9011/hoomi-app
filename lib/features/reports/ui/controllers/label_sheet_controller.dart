import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/logging/logs.dart';

// Sentinels used so copyWith(field: null) actually clears nullable fields.
const Object _sentinel = Object();

class LabelSheetState {
  const LabelSheetState({
    this.isLoading = false,
    this.error,
    this.fromId,
    this.toId,
    this.columns = 2,
    // Advanced config fields — A4 defaults
    this.sheetWidth = 210.0,
    this.sheetHeight = 297.0,
    this.rows = 4,
    this.cols = 2,
    this.topMarginMm = 10.0,
    this.leftMarginMm = 10.0,
    this.qrSizePx = 80.0,
    this.startPosition = 1,
    this.replaceMode = 'none',
    this.customReplaceText = '',
  });

  final bool isLoading;
  final Object? error;
  final int? fromId;
  final int? toId;
  final int columns;

  // Advanced label config
  final double sheetWidth;
  final double sheetHeight;
  final int rows;
  final int cols;
  final double topMarginMm;
  final double leftMarginMm;
  final double qrSizePx;
  final int startPosition;

  /// One of: none / all / hoomi-only / custom / regex
  final String replaceMode;
  final String customReplaceText;

  LabelSheetState copyWith({
    bool? isLoading,
    Object? error = _sentinel,
    Object? fromId = _sentinel,
    Object? toId = _sentinel,
    int? columns,
    double? sheetWidth,
    double? sheetHeight,
    int? rows,
    int? cols,
    double? topMarginMm,
    double? leftMarginMm,
    double? qrSizePx,
    int? startPosition,
    String? replaceMode,
    String? customReplaceText,
  }) {
    return LabelSheetState(
      isLoading: isLoading ?? this.isLoading,
      error: identical(error, _sentinel) ? this.error : error,
      fromId: identical(fromId, _sentinel) ? this.fromId : fromId as int?,
      toId: identical(toId, _sentinel) ? this.toId : toId as int?,
      columns: columns ?? this.columns,
      sheetWidth: sheetWidth ?? this.sheetWidth,
      sheetHeight: sheetHeight ?? this.sheetHeight,
      rows: rows ?? this.rows,
      cols: cols ?? this.cols,
      topMarginMm: topMarginMm ?? this.topMarginMm,
      leftMarginMm: leftMarginMm ?? this.leftMarginMm,
      qrSizePx: qrSizePx ?? this.qrSizePx,
      startPosition: startPosition ?? this.startPosition,
      replaceMode: replaceMode ?? this.replaceMode,
      customReplaceText: customReplaceText ?? this.customReplaceText,
    );
  }
}

final labelSheetControllerProvider =
    StateNotifierProvider<LabelSheetController, LabelSheetState>((ref) {
      return LabelSheetController();
    });

class LabelSheetController extends StateNotifier<LabelSheetState> {
  LabelSheetController() : super(const LabelSheetState());

  Future<void> generate(GlobalKey repaintKey) async {
    // Validation — OOM cap (RESEARCH.md Pitfall 5, T-21-05)
    final from = state.fromId;
    final to = state.toId;

    if (from == null || to == null) {
      state = state.copyWith(error: 'Required');
      return;
    }
    if (to < from) {
      state = state.copyWith(error: 'Must be >= From ID');
      return;
    }
    if ((to - from) > 100) {
      state = state.copyWith(error: 'Max 100 labels per sheet');
      return;
    }

    // Validate RepaintBoundary is in the live tree (T-21-07)
    final context = repaintKey.currentContext;
    if (context == null) {
      state = state.copyWith(error: 'Label preview not available');
      return;
    }

    state = state.copyWith(isLoading: true, error: null);
    try {
      final boundary = context.findRenderObject() as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) {
        state = state.copyWith(
          isLoading: false,
          error: 'Failed to generate image',
        );
        return;
      }
      final pngBytes = byteData.buffer.asUint8List();
      await _shareBytes(pngBytes, 'label_sheet.png');
    } catch (error) {
      printError(error, null, '[LabelSheetController] generate failed');
      state = state.copyWith(isLoading: false, error: error);
      return;
    }
    state = state.copyWith(isLoading: false);
  }

  void setFromId(int? v) => state = state.copyWith(fromId: v);

  void setToId(int? v) => state = state.copyWith(toId: v);

  void setColumns(int v) => state = state.copyWith(columns: v);

  // Advanced config setters
  void setSheetWidth(double v) => state = state.copyWith(sheetWidth: v);

  void setSheetHeight(double v) => state = state.copyWith(sheetHeight: v);

  void setRows(int v) => state = state.copyWith(rows: v);

  void setCols(int v) => state = state.copyWith(cols: v);

  void setTopMarginMm(double v) => state = state.copyWith(topMarginMm: v);

  void setLeftMarginMm(double v) => state = state.copyWith(leftMarginMm: v);

  void setQrSizePx(double v) => state = state.copyWith(qrSizePx: v);

  void setStartPosition(int v) => state = state.copyWith(startPosition: v);

  /// When switching to a non-custom/regex mode, clear customReplaceText.
  void setReplaceMode(String v) {
    final clearCustom = v != 'custom' && v != 'regex';
    state = state.copyWith(
      replaceMode: v,
      customReplaceText: clearCustom ? '' : state.customReplaceText,
    );
  }

  void setCustomReplaceText(String v) =>
      state = state.copyWith(customReplaceText: v);

  Future<void> _shareBytes(Uint8List bytes, String filename) async {
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$filename');
    await file.writeAsBytes(bytes);
    await Share.shareXFiles([XFile(file.path)]);
  }
}
