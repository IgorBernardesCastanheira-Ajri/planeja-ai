import 'package:flutter/material.dart';

abstract final class AppColors {
  static const graphiteBlack = Color(0xFF1A1A1F);
  static const black = Color(0xFF000000);
  static const darkPurple = Color(0xFF2A1545);
  static const darkPurpleLight = Color(0xFF3D2066);
  static const vibrantPurple = Color(0xFF9D4EDD);
  static const vibrantPurpleLight = Color(0xFFB56EFF);
  static const white = Color(0xFFFFFFFF);
  static const lightGrey = Color(0xFFB8B8C4);

  static const cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF321A52), Color(0xFF241038)],
  );

  static const buttonGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [vibrantPurpleLight, vibrantPurple],
  );

  static const backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF1F1F28), graphiteBlack],
  );
}
