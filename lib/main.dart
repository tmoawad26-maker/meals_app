import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:meals_app/core/global/theme/theme_provider.dart';
import 'package:provider/provider.dart';
import 'features/auth/data/firebase/firebase_options.dart';
import 'meal_app.dart';

void main() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const MealsApp())
  );
}



