import 'package:flutter/material.dart';

abstract final class HoomiShadows {
  static const List<BoxShadow> lightSm = [
    BoxShadow(color: Color(0x0A281E14), blurRadius: 2, offset: Offset(0, 1)),
  ];

  static const List<BoxShadow> lightMd = [
    BoxShadow(color: Color(0x0A281E14), blurRadius: 2, offset: Offset(0, 1)),
    BoxShadow(color: Color(0x0F281E14), blurRadius: 28, offset: Offset(0, 12)),
  ];

  static const List<BoxShadow> darkSm = [
    BoxShadow(color: Color(0x66000000), blurRadius: 1, offset: Offset(0, 1)),
  ];

  static const List<BoxShadow> darkMd = [
    BoxShadow(color: Color(0x66000000), blurRadius: 2, offset: Offset(0, 1)),
    BoxShadow(color: Color(0x59000000), blurRadius: 24, offset: Offset(0, 8)),
  ];

  static List<BoxShadow> sm(Brightness b) =>
      b == Brightness.light ? lightSm : darkSm;

  static List<BoxShadow> md(Brightness b) =>
      b == Brightness.light ? lightMd : darkMd;
}
