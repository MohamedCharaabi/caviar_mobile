import 'package:caviar/core/constants/string_constants.dart';
import 'package:flutter/material.dart';

final darkTheme = ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: const Color(0xFF191B22),
  appBarTheme: AppBarTheme(
    backgroundColor: const Color(0xFF191B22),
    elevation: 0,
    centerTitle: true,
    titleTextStyle: TextStyle(
      color: Colors.white,
      fontSize: 20,
      fontFamily: StringConstants.roboto,
      fontWeight: FontWeight.w700,
    ),
  ),
  colorScheme: const ColorScheme.dark(
    primary: Color(0xFFD62D2E),
    secondary: Color(0xFFFCBD12),
    surface: Color(0xFF626ABB),
    background: Color(0xFF2D3243),
    onBackground: Color(0xFFD9D9D9),
    onPrimary: Colors.white,
    primaryContainer: Color(0xFF2D3243),
    onSecondaryContainer: Color(0xFFDADADA),
    onPrimaryContainer: Color(0xFF4CAF50),
  ),
  shadowColor: const Color.fromARGB(255, 7, 7, 7),
  hintColor: const Color(0xFF979797),
  fontFamily: StringConstants.roboto,
  textTheme: TextTheme(
    titleSmall: TextStyle(
      color: Colors.white,
      fontSize: 14,
      fontFamily: StringConstants.roboto,
      fontWeight: FontWeight.w500,
    ),
    titleMedium: TextStyle(
      color: Colors.white,
      fontSize: 16,
      fontFamily: StringConstants.roboto,
      fontWeight: FontWeight.w600,
    ),
    titleLarge: TextStyle(
      color: Colors.white,
      fontSize: 24,
      fontFamily: StringConstants.roboto,
      fontWeight: FontWeight.w700,
    ),
    bodySmall: TextStyle(
      color: Colors.white,
      fontFamily: StringConstants.roboto,
      fontSize: 12,
      fontWeight: FontWeight.w400,
    ),
    bodyMedium: TextStyle(
      color: Colors.white,
      fontFamily: StringConstants.roboto,
      fontSize: 16,
      fontWeight: FontWeight.w500,
    ),
    bodyLarge: TextStyle(
      color: Colors.white,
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
