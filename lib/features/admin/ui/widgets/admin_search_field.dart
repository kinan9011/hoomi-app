import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/env.dart';
import '../../../../l10n/app_localizations.dart';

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
    setState(() {});
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: Env.searchDebounceMsec), () {
      if (mounted) widget.onChanged(value.trim());
    });
  }

  void _clear() {
    _debounce?.cancel();
    _controller.clear();
    setState(() {});
    widget.onChanged('');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SearchBar(
      controller: _controller,
      hintText: widget.hintText,
      leading: const Icon(Icons.search),
      elevation: const WidgetStatePropertyAll(0),
      textInputAction: TextInputAction.search,
      onChanged: _onChanged,
      onSubmitted: (value) {
        _debounce?.cancel();
        widget.onChanged(value.trim());
      },
      trailing: [
        if (_controller.text.isNotEmpty)
          IconButton(
            tooltip: l10n.clearSearch,
            icon: const Icon(Icons.close),
            onPressed: _clear,
          ),
      ],
    );
  }
}
