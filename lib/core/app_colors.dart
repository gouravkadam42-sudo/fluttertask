import 'package:flutter/material.dart';

class AppColors {
  static const appBarGradient = LinearGradient(
    colors: [
      Color(0xFF436EDD),
      Color(0xFFAF7CE3),
    ],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const bottomNavGradientTransparent = LinearGradient(
    colors: [
      Colors.transparent,
      Colors.transparent,
    ],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}
