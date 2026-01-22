import 'package:flutter/material.dart';
import 'package:islamy/Colors/AppColors.dart';

abstract class ThemeManger {
  static final ThemeData themeData = ThemeData(
    primaryColor: AppColors.gold,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.gold,
      type: BottomNavigationBarType.fixed,
      showUnselectedLabels: false,
      showSelectedLabels: true,
      // unselectedItemColor: AppColors.black,
      selectedItemColor: AppColors.white,
      selectedLabelStyle: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: AppColors.white,
      ),
    ),
  );
}
