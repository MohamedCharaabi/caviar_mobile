import 'package:caviar/core/constants/string_constants.dart';
import 'package:flutter/material.dart';

final lightTheme = ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: Colors.white,
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.white,
    elevation: 0,
    centerTitle: true,
    titleTextStyle: TextStyle(
      color: Colors.black,
      fontSize: 20,
      fontFamily: StringConstants.roboto,
      fontWeight: FontWeight.w700,
    ),
  ),
  colorScheme: const ColorScheme.light(
    primary: Color(0xFFD62D2E),
    secondary: Color(0xFFFCBD12),
    surface: Color(0xFF626ABB),
    onPrimary: Color(0xFF242640),
    onBackground: Color(0xFFD9D9D9),
    primaryContainer: Colors.white,
    onSecondaryContainer: Color(0xFFDADADA),
    onPrimaryContainer: Color(0xFF4CAF50),
  ),
  shadowColor: const Color(0x3F000000),
  hintColor: const Color(0xFF979797),
  textTheme: TextTheme(
    titleSmall: TextStyle(
      color: Colors.black,
      fontSize: 14,
      fontFamily: StringConstants.roboto,
      fontWeight: FontWeight.w500,
    ),
    titleMedium: TextStyle(
      color: Colors.black,
      fontSize: 16,
      fontFamily: StringConstants.roboto,
      fontWeight: FontWeight.w600,
    ),
    titleLarge: TextStyle(
      color: Colors.black,
      fontSize: 24,
      fontFamily: StringConstants.roboto,
      fontWeight: FontWeight.w700,
    ),
    bodySmall: TextStyle(
      color: Colors.black,
      fontFamily: StringConstants.roboto,
      fontSize: 12,
      fontWeight: FontWeight.w400,
    ),
    bodyMedium: TextStyle(
      color: const Color(0xFF1E1E1E),
      fontFamily: StringConstants.roboto,
      fontSize: 16,
      fontWeight: FontWeight.w500,
    ),
    bodyLarge: TextStyle(
      color: const Color(0xFF1E1E1E),
      fontFamily: StringConstants.roboto,
      fontSize: 20,
      fontWeight: FontWeight.w600,
    ),
  ),
  pageTransitionsTheme: const PageTransitionsTheme(
    builders: <TargetPlatform, PageTransitionsBuilder>{
      TargetPlatform.android: ZoomPageTransitionsBuilder(),
    },
  ),
);
