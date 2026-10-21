import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/env.dart';
import '../../../../core/widgets/glass/glass.dart';

/// Debounced search box for admin lists. Clearing fires immediately.
class AdminSearchField extends StatefulWidget {
  const AdminSearchField({
    super.key,
    required this.hintText,
    required this.onChanged,
    this.initialValue = '',
  });

  final String hintText;
  final ValueChanged<String> onChanged;
  final String initialValue;

  @override
  State<AdminSearchField> createState() => _AdminSearchFieldState();
}

class _AdminSearchFieldState extends State<AdminSearchField> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.initialValue,
  );
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    // Clearing (the field's own clear button) applies immediately.
    if (value.isEmpty) {
      widget.onChanged('');
      return;
    }
    _debounce = Timer(const Duration(milliseconds: Env.searchDebounceMsec), () {
      if (mounted) widget.onChanged(value.trim());
    });
  }

  @override
  Widget build(BuildContext context) {
    return HField(
      controller: _controller,
      hint: widget.hintText,
      icon: Icons.search_rounded,
      textInputAction: TextInputAction.search,
      onChanged: _onChanged,
      onSubmitted: (value) {
        _debounce?.cancel();
        widget.onChanged(value.trim());
      },
    );
  }
}
