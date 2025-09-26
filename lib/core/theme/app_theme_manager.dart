import 'package:flutter/material.dart';
import 'package:news_app/core/constants/app_colors.dart';

abstract class ThemeManager {
  static ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor:AppColors.scaffoldBackgroundColor,
    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: Colors.transparent,
      iconTheme: IconThemeData(size: 30, color:AppColors.generalTextColor),
      titleTextStyle: TextStyle(
        fontFamily: "Inter",
        fontSize: 24,
        fontWeight: FontWeight.w500,
        color: AppColors.generalTextColor,
      ),
    ),
    fontFamily: "Inter",
    textTheme: TextTheme(
      headlineSmall: TextStyle(
        fontFamily: "Inter",
        fontSize: 24,
        fontWeight: FontWeight.w500,
        color: AppColors.generalTextColor,
      ),
      titleLarge: TextStyle(
        fontFamily: "Inter",
        fontSize: 20,
        fontWeight: FontWeight.w500,
        color: AppColors.generalTextColor,
      ),
      titleMedium: TextStyle(
        fontFamily: "Inter",
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color:AppColors.generalTextColor,
      ),
      titleSmall: TextStyle(
        fontFamily: "Inter",
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: AppColors.generalTextColor,
      ),
      bodyLarge: TextStyle(
        fontFamily: "Inter",
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: AppColors.generalTextColor,
      ),
      bodyMedium: TextStyle(
        fontFamily: "Inter",
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: AppColors.generalTextColor,
      ),
    ),
  );
}