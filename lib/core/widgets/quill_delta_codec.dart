import 'dart:convert';

import 'package:flutter_quill_delta_from_html/flutter_quill_delta_from_html.dart';

/// Decode a recipe field that may be stored as one of:
///   - Quill delta JSON (Flutter client) — `[{"insert":"..."},...]`
///   - Tiptap HTML (Vue web client)        — `<p>...</p>`
///   - Plain text (legacy / manual edits)
///
/// Backend stores this field as an opaque string; both web and mobile
/// clients must be able to read each other's output. Returns an empty
/// list for null/empty/unparseable input so callers can use it directly
/// as a Quill `initialDelta`.
List<dynamic> decodeQuillDelta(String? raw) {
  if (raw == null || raw.trim().isEmpty) return const [];

  // 1. Already a Quill delta JSON array?
  try {
    final v = jsonDecode(raw);
    if (v is List) return v;
  } catch (_) {}

  // 2. Looks like HTML (Tiptap/ProseMirror emit `<p>`, `<strong>`, etc.)?
  if (_looksLikeHtml(raw)) {
    try {
      final delta = HtmlToDelta().convert(raw);
      return delta.toJson();
    } catch (_) {}
  }

  // 3. Plain text fallback — wrap as a single paragraph.
  return [
    {'insert': '$raw\n'},
  ];
}

bool _looksLikeHtml(String s) {
  final trimmed = s.trimLeft();
  return trimmed.startsWith('<') && trimmed.contains('>');
}
