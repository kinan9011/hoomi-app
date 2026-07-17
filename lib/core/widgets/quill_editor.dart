import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';

import '../theme/hoomi_colors.dart';

/// Shared rich-text editor used for recipe instructions and notes.
///
/// Wraps `flutter_quill` QuillEditor + QuillSimpleToolbar with Hoomi theme
/// tokens. Stores content as Quill delta JSON (List).
///
/// Usage:
///   - Editable: `HoomiQuillEditor(onChanged: (json) => save(json))`
///   - Read-only: `HoomiQuillEditor(readOnly: true, initialDelta: notes)`
class HoomiQuillEditor extends StatefulWidget {
  const HoomiQuillEditor({
    super.key,
    this.initialDelta,
    this.onChanged,
    this.readOnly = false,
    this.placeholder,
    this.minHeight = 160,
  });

  final List<dynamic>? initialDelta;
  final ValueChanged<List<dynamic>>? onChanged;
  final bool readOnly;
  final String? placeholder;
  final double? minHeight;

  @override
  State<HoomiQuillEditor> createState() => _HoomiQuillEditorState();
}

class _HoomiQuillEditorState extends State<HoomiQuillEditor> {
  late final QuillController _controller;
  late final FocusNode _focusNode;
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    final doc =
        widget.initialDelta == null || (widget.initialDelta as List).isEmpty
        ? Document()
        : Document.fromJson(widget.initialDelta as List);
    _controller = QuillController(
      document: doc,
      selection: const TextSelection.collapsed(offset: 0),
    );
    _focusNode = FocusNode();
    _scrollController = ScrollController();
    _controller.addListener(_emitChange);
  }

  @override
  void didUpdateWidget(covariant HoomiQuillEditor oldWidget) {
    super.didUpdateWidget(oldWidget);
    // ponytail: parent prefill() (e.g. edit-mode load) mutates the delta
    // after first mount. Without this hook the controller keeps the empty
    // Document from initState and the editor stays blank.
    if (!identical(widget.initialDelta, oldWidget.initialDelta) &&
        (widget.initialDelta?.isNotEmpty ?? false)) {
      _controller.document = Document.fromJson(widget.initialDelta as List);
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_emitChange);
    _controller.dispose();
    _focusNode.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _emitChange() {
    if (widget.onChanged == null) return;
    final raw = _controller.document.toDelta().toJson();
    widget.onChanged!(raw as List<dynamic>);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final placeholder = widget.placeholder;
    final customStyles = DefaultStyles(
      paragraph: DefaultTextBlockStyle(
        TextStyle(fontSize: 14, color: colors.ink, height: 1.5),
        const HorizontalSpacing(0, 0),
        const VerticalSpacing(6, 0),
        const VerticalSpacing(0, 0),
        null,
      ),
    );

    if (widget.readOnly) {
      if (_controller.document.isEmpty()) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Text(
            placeholder ?? '',
            style: TextStyle(color: colors.inkMuted),
          ),
        );
      }
      return Container(
        constraints: BoxConstraints(minHeight: widget.minHeight ?? 0),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: colors.surfaceAlt,
          borderRadius: BorderRadius.circular(12),
        ),
        child: QuillEditor.basic(
          controller: _controller,
          config: QuillEditorConfig(
            scrollable: false,
            padding: EdgeInsets.zero,
            showCursor: false,
            customStyles: customStyles,
          ),
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colors.hairline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          QuillSimpleToolbar(
            controller: _controller,
            config: const QuillSimpleToolbarConfig(
              multiRowsDisplay: false,
              showAlignmentButtons: false,
              showColorButton: false,
              showBackgroundColorButton: false,
              showFontFamily: false,
              showFontSize: false,
              showSearchButton: false,
              showSubscript: false,
              showSuperscript: false,
              showCodeBlock: false,
              showInlineCode: false,
              showQuote: true,
              showLink: true,
              showListBullets: true,
              showListNumbers: true,
              showListCheck: true,
              showHeaderStyle: true,
              showClearFormat: true,
              showIndent: false,
              showRedo: true,
              showUndo: true,
            ),
          ),
          Container(
            constraints: BoxConstraints(minHeight: widget.minHeight ?? 160),
            padding: const EdgeInsets.all(12),
            child: QuillEditor.basic(
              controller: _controller,
              focusNode: _focusNode,
              scrollController: _scrollController,
              config: QuillEditorConfig(
                placeholder: placeholder,
                padding: EdgeInsets.zero,
                customStyles: customStyles,
                expands: false,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
