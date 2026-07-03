import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  
  static const String fontSans = 'Inter';
  static const String fontSerif = 'InstrumentSerif';
  static const String fontMono = 'JetBrainsMono';

 
  static TextStyle headlineLarge = const TextStyle(
    fontFamily: fontSerif,
    fontSize: 32,
    fontWeight: FontWeight.w600,
    height: 1.2,
    letterSpacing: -0.5,
    color: AppColors.ink,
  );

  static TextStyle headlineMedium = const TextStyle(
    fontFamily: fontSerif,
    fontSize: 24,
    fontWeight: FontWeight.w600,
    height: 1.3,
    letterSpacing: -0.3,
    color: AppColors.ink,
  );

  static TextStyle headlineSmall = const TextStyle(
    fontFamily: fontSerif,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 1.4,
    color: AppColors.ink,
  );

 
  static TextStyle bodyLarge = const TextStyle(
    fontFamily: fontSans,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColors.ink,
  );

  static TextStyle bodyMedium = const TextStyle(
    fontFamily: fontSans,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColors.ink,
  );

  static TextStyle bodySmall = const TextStyle(
    fontFamily: fontSans,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColors.mutedForeground,
  );

 
  static TextStyle labelLarge = const TextStyle(
    fontFamily: fontSans,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.2,
    letterSpacing: 0.3,
    color: AppColors.ink,
  );

  static TextStyle labelSmall = const TextStyle(
    fontFamily: fontSans,
    fontSize: 11,
    fontWeight: FontWeight.w500,
    height: 1.2,
    letterSpacing: 0.2,
    color: AppColors.mutedForeground,
  );

  
  static TextStyle veteranBadge = const TextStyle(
    fontFamily: fontSans,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.2,
    letterSpacing: 0.2,
    color: AppColors.veteranBadgeText,
  );

  
  static TextStyle code = const TextStyle(
    fontFamily: fontMono,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.4,
    color: AppColors.mutedForeground,
  );
}