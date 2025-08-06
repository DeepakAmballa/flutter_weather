import 'package:flutter/material.dart';
import 'screens/onboarding_screen.dart';
import 'constants/colors.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather Forecast',
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: AppColors.primaryPurple,
        scaffoldBackgroundColor: AppColors.backgroundColor,
        fontFamily: 'Montserrat',
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const OnboardingScreen(),
    );
  }
}
