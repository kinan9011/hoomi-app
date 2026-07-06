import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PageHeader {
  const PageHeader({
    required this.title,
    this.leading,
    this.actions = const [],
  });

  final String title;
  final Widget? leading;
  final List<Widget> actions;
}

class PageHeaderController extends StateNotifier<PageHeader?> {
  PageHeaderController() : super(null);

  void set(PageHeader header) => state = header;

  void clear() => state = null;
}

final pageHeaderProvider =
    StateNotifierProvider<PageHeaderController, PageHeader?>(
  (ref) => PageHeaderController(),
);
