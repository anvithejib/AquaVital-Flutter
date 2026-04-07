import 'package:flutter/material.dart';

/// App-wide color constants
class AppColors {
  // Primary Palette
  static const Color primaryAqua = Color(0xFF00B4D8);
  static const Color primaryAquaDark = Color(0xFF0096B7);
  static const Color primaryAquaLight = Color(0xFF48CAE4);
  
  // Secondary - Mint Green
  static const Color mintGreen = Color(0xFF95D5B2);
  static const Color mintGreenDark = Color(0xFF74C69D);
  static const Color mintGreenLight = Color(0xFFB7E4C7);
  
  // Background Colors
  static const Color backgroundLight = Color(0xFFF8F9FA);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color cardLight = Color(0xFFFFFFFF);
  
  // Dark Mode Colors
  static const Color backgroundDark = Color(0xFF1A1A2E);
  static const Color surfaceDark = Color(0xFF16213E);
  static const Color cardDark = Color(0xFF0F3460);
  
  // Text Colors
  static const Color textPrimary = Color(0xFF2B2D42);
  static const Color textSecondary = Color(0xFF8D99AE);
  static const Color textLight = Color(0xFFADB5BD);
  static const Color textDarkPrimary = Color(0xFFEDF2F4);
  static const Color textDarkSecondary = Color(0xFF8D99AE);
  
  // Status Colors
  static const Color success = Color(0xFF2DC653);
  static const Color warning = Color(0xFFFFB703);
  static const Color error = Color(0xFFEF233C);
  static const Color info = Color(0xFF00B4D8);
  
  // Chart Colors
  static const List<Color> chartColors = [
    Color(0xFF00B4D8),
    Color(0xFF95D5B2),
    Color(0xFF48CAE4),
    Color(0xFFFFB703),
    Color(0xFF2DC653),
    Color(0xFFEF233C),
    Color(0xFF8D99AE),
  ];
  
  // Gradient
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryAqua, mintGreen],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF00B4D8), Color(0xFF48CAE4)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
