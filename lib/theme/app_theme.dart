import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.backgroundDark,
      primaryColor: AppColors.accentBlue1,
      textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme)
          .copyWith(
            displayLarge: GoogleFonts.inter(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: AppColors.textHeader,
            ),
            headlineMedium: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.textHeader,
            ),
            bodyLarge: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.textBody,
            ),
            bodyMedium: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: AppColors.textMuted,
            ),
            labelLarge: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.textHeader,
            ),
          ),
      iconTheme: const IconThemeData(color: AppColors.textHeader),
      colorScheme: const ColorScheme.dark(
        primary: AppColors.accentBlue1,
        secondary: AppColors.accentBlue2,
        surface: AppColors.cardFill,
        error: AppColors.accentRed1,
        onSurface: AppColors.textHeader,
      ),
    );
  }
}
