import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Themes {
  static ThemeData defaultTheme = ThemeData(
    brightness: Brightness.light,
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      elevation: 8,
      backgroundColor: Color.fromARGB(255, 255, 255, 255),
      selectedItemColor: Color.fromARGB(255, 29, 25, 41),
      selectedLabelStyle: TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.w700,
        color: Color.fromARGB(255, 29, 25, 41),
      ),
      unselectedLabelStyle: TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.w500,
        color: Color.fromARGB(255, 110, 124, 135),
      ),
      showUnselectedLabels: true,
    ),
    scaffoldBackgroundColor: Color.fromARGB(255, 255, 255, 255),
    textTheme: GoogleFonts.plusJakartaSansTextTheme(TextTheme(
      titleLarge: TextStyle(
        fontWeight: FontWeight.w700,
      ),
    )),
    appBarTheme: const AppBarTheme(
      color: Color.fromARGB(255, 255, 255, 255),
      foregroundColor: Color.fromARGB(255, 0, 0, 0),
      elevation: 0,
    ),
    useMaterial3: true,
  );
}
