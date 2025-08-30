
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color primaryColor = Color(0xffef7039);
   static const Color secondaryColor = Color(0xffe17d50);
  static const Color darkPrimary = Color(0xffC35321);
  static const Color white = Color(0xffffffff);
  static const Color black = Color(0xff000000);
  static const Color grey = Color(0xff808080);
  static const Color border = Color(0xffC0C0C0);
  static const Color lightGrey = Color(0xffD9D9D9);
  static const Color green = Color(0xff08875D);
   static const Color iconColor = Color(0xff7c92a6); 
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: primaryColor,
    scaffoldBackgroundColor: white,
    appBarTheme: const AppBarTheme(
      backgroundColor: primaryColor,
      titleTextStyle: TextStyle(color: white, fontSize: 18, fontWeight: FontWeight.bold),
      iconTheme: IconThemeData(color: white),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: border, width: 1),
      ),
    ),
    
    iconTheme: const IconThemeData(
      color: border,
      size: 20,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        padding: const EdgeInsets.symmetric(vertical: 14),
      ),
    ),
    textTheme: GoogleFonts.interTextTheme().copyWith(
      bodyLarge: GoogleFonts.inter(fontSize: 16, color: black),
      bodyMedium: GoogleFonts.inter(fontSize: 14, color: black),
      titleLarge: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w600),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: primaryColor,
    scaffoldBackgroundColor: black,
    appBarTheme: const AppBarTheme(
      backgroundColor: primaryColor,
      titleTextStyle: TextStyle(color: white, fontSize: 18, fontWeight: FontWeight.bold),
      iconTheme: IconThemeData(color: white),
    ),
    iconTheme: const IconThemeData(
      color: border,
      size: 20,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.grey[800],
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: grey, width: 1),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        padding: const EdgeInsets.symmetric(vertical: 14),
      ),
    ),
    textTheme: GoogleFonts.interTextTheme().copyWith(
      bodyLarge: GoogleFonts.inter(fontSize: 16, color: border),
      bodyMedium: GoogleFonts.inter(fontSize: 14, color: black),
      titleLarge: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w600),
    ),
  );
}