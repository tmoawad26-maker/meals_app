import 'package:flutter/material.dart';
import 'package:meals_app/core/global/theme/app_colors/app_colors_dark.dart';

ThemeData getDarkTheme() => ThemeData(
  primaryColor: AppColorsDark.primaryColor,
  scaffoldBackgroundColor: AppColorsDark.scaffoldColor,
  appBarTheme: AppBarTheme(
    backgroundColor: AppColorsDark.appBarColor,
    elevation: 4
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: AppColorsDark.textFieldColor,
    hintStyle: TextStyle(
      color: AppColorsDark.kHintTextColor
    ),
    prefixIconColor: AppColorsDark.prefixIconColor,
    enabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(
        color: AppColorsDark.textFieldColor
      ),
      borderRadius: BorderRadius.circular(16),
    )
  ),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(
      color: AppColorsDark.bodyLargeColor
    ),
    bodyMedium: TextStyle(
      color: AppColorsDark.bodyMediumColor
    )
  ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: AppColorsDark.bottomNavigationBarColor,
    type: BottomNavigationBarType.fixed,
    selectedItemColor: AppColorsDark.kSelectedItemColor,
    unselectedItemColor: AppColorsDark.kUnselectedItemColor,
  ),
  cardTheme: const CardTheme(
    color: AppColorsDark.cardItemColor,
  ),
  progressIndicatorTheme: const ProgressIndicatorThemeData(
    color: AppColorsDark.loadingIndicatorColor
  )
);