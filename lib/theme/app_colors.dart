import 'package:flutter/material.dart';

// Configuring Obtainium for Urbex App

class AppColors {
  // Backgrounds
  static const Color backgroundDark = Color(0xFF070A10);
  static const Color backgroundDarker = Color(0xFF0A0A1A);
  static const Color backgroundDeep = Color(0xFF0D1B2A);

  // Gradients Background Colors
  static const Color bgGradientStart1 = Color(0xFF0F0C29);
  static const Color bgGradientMid1 = Color(0xFF1A1040);
  static const Color bgGradientEnd1 = Color(0xFF0D1B2A);

  static const Color bgGradientStart2 = Color(0xFF0A0A1A);
  static const Color bgGradientEnd2 = Color(0xFF0D1520);

  // Accents
  static const Color accentBlue1 = Color(0xFF448EF7);
  static const Color accentBlue2 = Color(0xFF2F5FD1);

  static const Color accentGreen1 = Color(0xFF4ECBA0);
  static const Color accentGreen2 = Color(0xFF2E8466);

  static const Color accentOrange1 = Color(0xFFFFB84D);
  static const Color accentOrange2 = Color(0xFFD18C2F);

  static const Color accentRed1 = Color(0xFFFF6B6B);

  // Text Colors
  static const Color textHeader = Color(0xFFFFFFFF);
  static const Color textBody = Color(0xE6FFFFFF); // 90%
  static const Color textMuted = Color(0x80FFFFFF); // 50%
  static const Color textFaded = Color(0x66FFFFFF); // 40%

  // Elements
  static const Color cardFill = Color(0xF20D1520);
  static const Color cardStroke = Color(0x1AFFFFFF);
  static const Color overlayDark = Color(0xF20D1520);
  static const Color glassFill = Color(0x14FFFFFF);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [accentBlue1, accentBlue2],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient greenGradient = LinearGradient(
    colors: [accentGreen1, accentGreen2],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient orangeGradient = LinearGradient(
    colors: [accentOrange1, accentOrange2],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
