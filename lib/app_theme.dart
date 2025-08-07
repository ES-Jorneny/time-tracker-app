import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryColor = Colors.blueGrey;
  static const Color accentColor = Colors.white;
  static const Color backgroundColor = Color(0xFFF0F4F8);
  static const Color cardColor = Color(0xFFE3F2FD);
  static const Color taskCardColor = Color(0xFFD0F0C0);

  static ThemeData get themeData {
    return ThemeData(
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryColor,
        foregroundColor: accentColor,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: accentColor,
        ),
        iconTheme: IconThemeData(color: accentColor),
      ),
      drawerTheme: const DrawerThemeData(
        backgroundColor: primaryColor,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: accentColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: primaryColor, width: 1.5),
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: primaryColor, width: 2),
          borderRadius: BorderRadius.circular(10),
        ),
        labelStyle: const TextStyle(color: primaryColor),
        hintStyle: const TextStyle(color: Colors.grey),
      ),
      cardTheme: const CardThemeData(
        color: cardColor,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
      tabBarTheme: const TabBarThemeData(
        labelColor: Colors.white,
        unselectedLabelColor: Colors.white60,
        indicator: UnderlineTabIndicator(
          borderSide: BorderSide(width: 2.0, color: Colors.white),
        ),
      ),
      iconTheme: const IconThemeData(color: primaryColor),
    );
  }
}