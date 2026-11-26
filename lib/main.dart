import 'package:flutter/material.dart';

import 'screens/home_shell.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      brightness: Brightness.light,
      seedColor: const Color(0xFF315C79),
    );

    return MaterialApp(
      title: 'Student Portal',
      theme: ThemeData(
        colorScheme: colorScheme,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F7F8),
        textTheme: ThemeData.light().textTheme.apply(
          bodyColor: const Color(0xFF18313F),
          displayColor: const Color(0xFF18313F),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: const Color(0xFFF5F7F8),
          foregroundColor: colorScheme.onSurface,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: false,
          titleTextStyle: const TextStyle(
            color: Color(0xFF18313F),
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
        ),
        cardTheme: CardThemeData(
          elevation: 0,
          color: Colors.white,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Color(0xFFE7ECEE)),
          ),
        ),
        dividerTheme: const DividerThemeData(
          color: Color(0xFFE7ECEE),
          thickness: 1,
        ),
        navigationBarTheme: NavigationBarThemeData(
          height: 68,
          backgroundColor: Colors.transparent,
          indicatorColor: const Color(0xFFE7EEF2),
          elevation: 0,
          shadowColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          labelTextStyle: WidgetStateProperty.all(
            const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
      home: const HomeShell(),
    );
  }
}
