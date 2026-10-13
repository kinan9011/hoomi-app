import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' show Rect;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../../core/logging/logs.dart';
import '../../data/report_file_sharer.dart';

// Sentinels used so copyWith(field: null) actually clears nullable fields.
const Object _sentinel = Object();

/// Why the current label sheet settings can't be generated.
enum LabelSheetIssue {
  fromRequired,
  toRequired,
  rangeOrder,
  tooMany,

  /// Rows/columns/margins/start position don't fit the sheet.
  layout,
}

class LabelSheetState {
  const LabelSheetState({
    this.isLoading = false,
    this.error,
    this.showIssues = false,
    this.fromId,
    this.toId,
    // A4, 2 × 4 labels — the most common sticker sheet.
    this.sheetWidth = 210.0,
    this.sheetHeight = 297.0,
    this.rows = 4,
    this.cols = 2,
    this.topMarginMm = 10.0,
    this.leftMarginMm = 10.0,
    this.startPosition = 1,
  });

  /// Upper bound per export; keeps PDF generation on the UI isolate snappy.
  static const maxLabels = 500;

  /// Smallest cell that still fits a scannable QR code plus its ID.
  static const minCellMm = 12.0;

  final bool isLoading;

  /// Generation/share failure (not validation — see [issues]).
  final Object? error;

  /// Validation issues are only shown after the first Generate tap.
  final bool showIssues;
  final int? fromId;
  final int? toId;

  // Sheet layout, millimetres.
  final double sheetWidth;
  final double sheetHeight;
  final int rows;
  final int cols;
  final double topMarginMm;

  /// Applied to both left and right edges.
  final double leftMarginMm;

  /// 1-based cell of the first page to start at, so a partly used sheet can
  /// be fed again.
  final int startPosition;

  int get labelsPerPage => rows * cols;

  int get labelCount {
    final from = fromId;
    final to = toId;
    if (from == null || to == null || to < from) return 0;
    return to - from + 1;
  }

  int get pageCount {
    if (labelCount == 0 || labelsPerPage <= 0) return 0;
    return ((startPosition - 1 + labelCount) / labelsPerPage).ceil();
  }

  double get cellWidthMm =>
      cols <= 0 ? 0 : (sheetWidth - 2 * leftMarginMm) / cols;

  double get cellHeightMm =>
      rows <= 0 ? 0 : (sheetHeight - 2 * topMarginMm) / rows;

  Set<LabelSheetIssue> get issues {
    final from = fromId;
    final to = toId;
    return {
      if (from == null || from < 1) LabelSheetIssue.fromRequired,
      if (to == null || to < 1)
        LabelSheetIssue.toRequired
      else if (from != null && to < from)
        LabelSheetIssue.rangeOrder
      else if (labelCount > maxLabels)
        LabelSheetIssue.tooMany,
      if (rows < 1 ||
          cols < 1 ||
          topMarginMm < 0 ||
          leftMarginMm < 0 ||
          cellWidthMm < minCellMm ||
          cellHeightMm < minCellMm ||
          startPosition < 1 ||
          startPosition > labelsPerPage)
        LabelSheetIssue.layout,
    };
  }

  LabelSheetState copyWith({
    bool? isLoading,
    Object? error = _sentinel,
    bool? showIssues,
    Object? fromId = _sentinel,
    Object? toId = _sentinel,
    double? sheetWidth,
    double? sheetHeight,
    int? rows,
    int? cols,
    double? topMarginMm,
    double? leftMarginMm,
    int? startPosition,
  }) {
    return LabelSheetState(
      isLoading: isLoading ?? this.isLoading,
      error: identical(error, _sentinel) ? this.error : error,
      showIssues: showIssues ?? this.showIssues,
      fromId: identical(fromId, _sentinel) ? this.fromId : fromId as int?,
      toId: identical(toId, _sentinel) ? this.toId : toId as int?,
      sheetWidth: sheetWidth ?? this.sheetWidth,
      sheetHeight: sheetHeight ?? this.sheetHeight,
      rows: rows ?? this.rows,
      cols: cols ?? this.cols,
      topMarginMm: topMarginMm ?? this.topMarginMm,
      leftMarginMm: leftMarginMm ?? this.leftMarginMm,
      startPosition: startPosition ?? this.startPosition,
    );
  }
}

final labelSheetControllerProvider =
    StateNotifierProvider<LabelSheetController, LabelSheetState>((ref) {
      return LabelSheetController(share: ref.read(reportFileSharerProvider));
    });

class LabelSheetController extends StateNotifier<LabelSheetState> {
  LabelSheetController({
    ReportFileSharer share = shareReportFile,
    DateTime Function() clock = DateTime.now,
  }) : _share = share,
       _clock = clock,
       super(const LabelSheetState());

  final ReportFileSharer _share;
  final DateTime Function() _clock;

  /// Validates, builds the PDF and hands it to the share sheet. Returns
  /// `false` when validation failed (issues are then visible in the state).
  Future<bool> generate({Rect? shareOrigin}) async {
    if (state.isLoading) return false;
    if (state.issues.isNotEmpty) {
      state = state.copyWith(showIssues: true, error: null);
      return false;
    }
    state = state.copyWith(isLoading: true, showIssues: true, error: null);
    try {
      final bytes = await buildLabelSheetPdf(state);
      if (!mounted) return false;
      await _share(
        bytes,
        reportFileName('labels', 'pdf', _clock()),
        mimeType: 'application/pdf',
        origin: shareOrigin,
      );
    } catch (error) {
      printError(error, null, '[LabelSheetController] generate failed');
      if (mounted) state = state.copyWith(isLoading: false, error: error);
      return false;
    }
    if (mounted) state = state.copyWith(isLoading: false);
    return true;
  }

  void setFromId(int? v) => state = state.copyWith(fromId: v, error: null);

  void setToId(int? v) => state = state.copyWith(toId: v, error: null);

  void setSheetWidth(double v) => state = state.copyWith(sheetWidth: v);

  void setSheetHeight(double v) => state = state.copyWith(sheetHeight: v);

  void setRows(int v) => state = state.copyWith(rows: v);

  void setCols(int v) => state = state.copyWith(cols: v);

  void setTopMarginMm(double v) => state = state.copyWith(topMarginMm: v);

  void setLeftMarginMm(double v) => state = state.copyWith(leftMarginMm: v);

  void setStartPosition(int v) => state = state.copyWith(startPosition: v);
}

/// `000-123` — the zero-padded form the backend serialises asset IDs as.
/// The in-app scanner accepts it (and the plain number).
String formatAssetId(int id) {
  final padded = id.toString().padLeft(6, '0');
  return '${padded.substring(0, 3)}-${padded.substring(3)}';
}

/// Builds a printable PDF at the sheet's real size, one page per sheet.
///
/// ponytail: runs on the UI isolate; fine up to [LabelSheetState.maxLabels],
/// move to `Isolate.run` if that cap is raised.
Future<Uint8List> buildLabelSheetPdf(LabelSheetState s) {
  const mm = PdfPageFormat.mm;
  final format = PdfPageFormat(
    s.sheetWidth * mm,
    s.sheetHeight * mm,
    marginTop: s.topMarginMm * mm,
    marginBottom: s.topMarginMm * mm,
    marginLeft: s.leftMarginMm * mm,
    marginRight: s.leftMarginMm * mm,
  );
  // Shave a hair off so float rounding can't overflow the page.
  final cellW = format.availableWidth / s.cols - 0.01;
  final cellH = format.availableHeight / s.rows - 0.01;
  final fontSize = math.min(9.0, cellH * 0.14);
  final qrSize = math.min(cellW, cellH - fontSize * 1.6) * 0.9;

  final from = s.fromId!;
  final slots = <int?>[
    for (var i = 1; i < s.startPosition; i++) null,
    for (var id = from; id <= s.toId!; id++) id,
  ];

  final doc = pw.Document(title: 'Hoomi labels', creator: 'Hoomi');
  for (var start = 0; start < slots.length; start += s.labelsPerPage) {
    final page = slots.sublist(
      start,
      math.min(start + s.labelsPerPage, slots.length),
    );
    doc.addPage(
      pw.Page(
        pageFormat: format,
        build: (_) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            for (var r = 0; r < s.rows; r++)
              pw.Row(
                children: [
                  for (var c = 0; c < s.cols; c++)
                    pw.SizedBox(
                      width: cellW,
                      height: cellH,
                      child: _labelCell(
                        r * s.cols + c < page.length
                            ? page[r * s.cols + c]
                            : null,
                        qrSize,
                        fontSize,
                      ),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
  return doc.save();
}

pw.Widget? _labelCell(int? assetId, double qrSize, double fontSize) {
  if (assetId == null) return null;
  final label = formatAssetId(assetId);
  return pw.Column(
    mainAxisAlignment: pw.MainAxisAlignment.center,
    children: [
      pw.BarcodeWidget(
        barcode: pw.Barcode.qrCode(),
        data: label,
        width: qrSize,
        height: qrSize,
        drawText: false,
      ),
      pw.SizedBox(height: fontSize * 0.3),
      pw.Text(label, style: pw.TextStyle(fontSize: fontSize)),
    ],
  );
}
