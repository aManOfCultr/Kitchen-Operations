import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Themes {
  static ThemeData defaultTheme = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: Color.fromARGB(255, 255, 255, 255),
      textTheme: GoogleFonts.plusJakartaSansTextTheme(TextTheme(
        titleLarge: TextStyle(
          fontWeight: FontWeight.w700,
        ),
      )),
      appBarTheme: AppBarTheme(
        color: Color.fromARGB(255, 255, 255, 255),
        foregroundColor: Color.fromARGB(255, 0, 0, 0),
        elevation: 0,
      ));
}
