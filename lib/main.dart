import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'theme_controller.dart';

void main() {
  runApp(const ForestFunAcademy());
}

class ForestFunAcademy extends StatelessWidget {
  const ForestFunAcademy({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: appThemeMode,
      builder: (context, currentMode, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Joker Carnival Hangman',
          themeMode: currentMode,

          theme: ThemeData(
            useMaterial3: true,
            fontFamily: 'Arial',
            scaffoldBackgroundColor: const Color(0xFF35105C),
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFFFFD700),
              brightness: Brightness.light,
              primary: const Color(0xFF9B30FF),
              secondary: const Color(0xFF39FF14),
            ),
          ),

          darkTheme: ThemeData(
            useMaterial3: true,
            fontFamily: 'Arial',
            scaffoldBackgroundColor: const Color(0xFF19052F),
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFFB026FF),
              brightness: Brightness.dark,
              primary: const Color(0xFFB026FF),
              secondary: const Color(0xFF39FF14),
            ),
          ),

          home: const HomeScreen(),
        );
      },
    );
  }
}
