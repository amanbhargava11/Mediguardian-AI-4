import 'package:flutter/material.dart';

class AppGradients {
  AppGradients._();

  // PRIMARY GRADIENT

  static const LinearGradient primaryGradient =
      LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF00C9A7),
      Color(0xFF00E0B8),
    ],
  );

  // SOFT BACKGROUND

  static const LinearGradient softBackgroundGradient =
      LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFFF7FCFA),
      Color(0xFFEAF8F4),
    ],
  );

  // CARD GRADIENT

  static const LinearGradient cardGradient =
      LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFFFFFF),
      Color(0xFFF2FBF8),
    ],
  );

  // GLASS EFFECT

  static const LinearGradient glassGradient =
      LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0x66FFFFFF),
      Color(0x22FFFFFF),
    ],
  );

  // DARK CARD

  static const LinearGradient darkCardGradient =
      LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF122B26),
      Color(0xFF0C1F1C),
    ],
  );

  // GLOW EFFECT

  static const RadialGradient glowGradient =
      RadialGradient(
    colors: [
      Color(0x3300E0B8),
      Colors.transparent,
    ],
    radius: 0.9,
  );
}