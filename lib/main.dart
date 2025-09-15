import 'package:flutter/material.dart';
import 'dashboard.dart';

void main() {
  runApp(const GeoTradeApp());
}

class GeoTradeApp extends StatefulWidget {
  const GeoTradeApp({super.key});

  @override
  State<GeoTradeApp> createState() => _GeoTradeAppState();
}

class _GeoTradeAppState extends State<GeoTradeApp> {
  ThemeMode _themeMode = ThemeMode.dark; // Start in dark mode

  static const Color kGold = Color(0xFFD4AF37);

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    final darkTheme = ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: Colors.black,
      primaryColor: kGold,
      colorScheme: ColorScheme.dark(
        primary: kGold,
        secondary: Colors.grey.shade300,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.black,
        foregroundColor: kGold,
        elevation: 0,
        iconTheme: IconThemeData(color: kGold),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: kGold,
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );

    final lightTheme = ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: Colors.grey.shade100,
      primaryColor: kGold,
      colorScheme: ColorScheme.light(
        primary: kGold,
        secondary: Colors.grey.shade800,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: kGold,
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GeoTrade',
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: _themeMode,
      home: HomePage(
        isDarkMode: _themeMode == ThemeMode.dark,
        onThemeToggle: _toggleTheme,
      ),
    );
  }
}
