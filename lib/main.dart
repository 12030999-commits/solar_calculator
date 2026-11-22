import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const SolarCalculatorApp());
}

class SolarCalculatorApp extends StatelessWidget {
  const SolarCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Solar Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.sun,
          primary: AppColors.dark,
        ),
        scaffoldBackgroundColor: AppColors.background,
        // Same look for every text field in the app
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
