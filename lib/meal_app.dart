import 'package:flutter/material.dart';
import 'package:meals_app/core/global/theme/theme_data/get_dark_theme.dart';
import 'package:meals_app/core/global/theme/theme_data/get_theme_data_light.dart';
import 'package:meals_app/core/global/theme/theme_provider.dart';
import 'package:meals_app/screens/splash_screen.dart';
import 'package:provider/provider.dart';

import 'features/auth/ui/views/login_view.dart';
import 'features/auth/ui/views/register_view.dart';
class MealsApp extends StatelessWidget {
  const MealsApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return MaterialApp(
      home:  const SplashScreen(),
      theme: getThemeDataLight(),
      darkTheme: getDarkTheme(),
     // localizationsDelegates: const [
     //    AppLocalizations.delegate,
     // ],
      // supportedLocales: const [
      //   Locale('en'),
      //   Locale('ar'),
      // ],
      themeMode: themeProvider.themeMode,
      routes: {
        LoginView.id : (context) => const LoginView(),
        RegisterView.id : (context) => const RegisterView(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}