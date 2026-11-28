import 'package:fa6_mercado/commons/app_theme.dart';
import 'package:fa6_mercado/commons/theme_notif.dart';
import 'package:fa6_mercado/screens/login_screen.dart';
import 'package:flutter/material.dart';


void main() {
  runApp(const MovieApp());
}

class MovieApp extends StatelessWidget {
  const MovieApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, ThemeMode currentMode, __) {
        return MaterialApp(
          title: 'Movie List',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: currentMode,
          home: const AuthScreen(),
        );
      },
    );
  }
}
