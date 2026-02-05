import 'package:flutter/material.dart';

import '../app_colors/app_colors_light.dart';
 ThemeData getThemeDataLight() => ThemeData(
      primaryColor: AppColorsLight.primaryAppColor,
      scaffoldBackgroundColor: AppColorsLight.scaffoldColor,
      appBarTheme:  AppBarTheme(
        backgroundColor: AppColorsLight.appBarColor,
        elevation: 0,
      ),
      textTheme:  const TextTheme(
        bodyLarge: TextStyle(
          color: AppColorsLight.textColor
        ),
        bodyMedium: TextStyle(
          color: AppColorsLight.textColor
        )
      ),
   inputDecorationTheme: InputDecorationTheme(
       filled: true,
       fillColor: AppColorsLight.textFieldColor,
       hintStyle: TextStyle(
           color: AppColorsLight.kHintTextColor
       ),
       prefixIconColor: AppColorsLight.prefixIconColor,
       enabledBorder: OutlineInputBorder(
         borderSide: const BorderSide(
           color: AppColorsLight.textFieldColor
         ),
         borderRadius: BorderRadius.circular(16),
       )
   ),
      textButtonTheme:  const TextButtonThemeData(
          style: ButtonStyle(
              foregroundColor: WidgetStatePropertyAll(
                  AppColorsLight.kTextButtonColor
              )
          )
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColorsLight.bottomNavigationBarColor,
        selectedItemColor: AppColorsLight.kSelectedItemColor,
        unselectedItemColor: AppColorsLight.kUnselectedItemColor,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
      ),
      cardTheme:  CardTheme(
        color: AppColorsLight.cardColor,
        elevation: 10,
        shadowColor: AppColorsLight.cardShadowColor
      ),
      listTileTheme: ListTileThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
        tileColor: AppColorsLight.listTileColor
  ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColorsLight.loadingIndicatorColor
      )
  );