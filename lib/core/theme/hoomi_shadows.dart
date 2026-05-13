import 'package:flutter/material.dart';

abstract final class HoomiShadows {
  static const List<BoxShadow> sm = [
    BoxShadow(color: Color(0x0A281E14), blurRadius: 2, offset: Offset(0, 1)),
  ];

  static const List<BoxShadow> md = [
    BoxShadow(color: Color(0x0A281E14), blurRadius: 2, offset: Offset(0, 1)),
    BoxShadow(color: Color(0x0F281E14), blurRadius: 28, offset: Offset(0, 12)),
  ];
}
