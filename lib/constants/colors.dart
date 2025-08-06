import 'package:flutter/material.dart';

class AppColors {
  // Primary gradient colors
  static const Color primaryBlue = Color(0xFF2575FC);
  static const Color primaryPurple = Color(0xFF6A11CB);
  
  // Secondary colors
  static const Color accentOrange = Color(0xFFFF6B6B);
  static const Color accentYellow = Color(0xFFFFE66D);
  
  // Background colors
  static const Color backgroundColor = Color(0xFFF8F9FA);
  static const Color cardBackground = Color(0xFFFFFFFF);
  
  // Text colors
  static const Color textPrimary = Color(0xFF2C3E50);
  static const Color textSecondary = Color(0xFF7F8C8D);
  static const Color textWhite = Color(0xFFFFFFFF);
  
  // Weather condition colors
  static const Color sunnyColor = Color(0xFFFFB74D);
  static const Color cloudyColor = Color(0xFF90A4AE);
  static const Color rainyColor = Color(0xFF42A5F5);
  static const Color snowyColor = Color(0xFFE1F5FE);
  
  // Air quality colors
  static const Color aqiGood = Color(0xFF4CAF50);
  static const Color aqiFair = Color(0xFF8BC34A);
  static const Color aqiModerate = Color(0xFFFFEB3B);
  static const Color aqiPoor = Color(0xFFFF9800);
  static const Color aqiVeryPoor = Color(0xFFF44336);
  
  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryPurple, primaryBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient sunnyGradient = LinearGradient(
    colors: [Color(0xFFFFB74D), Color(0xFFFF8A65)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient cloudyGradient = LinearGradient(
    colors: [Color(0xFF90A4AE), Color(0xFF607D8B)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient rainyGradient = LinearGradient(
    colors: [Color(0xFF42A5F5), Color(0xFF1976D2)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
