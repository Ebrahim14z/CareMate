import 'package:flutter/material.dart';

ThemeData English = ThemeData(
  fontFamily: "appfont",
  textTheme: TextTheme(
    headlineLarge: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
    headlineMedium: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 16,
      color: Colors.grey[300],
    ),
    bodyLarge: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
  ),
);

ThemeData Arabic = ThemeData(
  fontFamily: "cairo",
  textTheme: TextTheme(
    headlineLarge: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
    headlineMedium: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 16,
      color: Colors.grey[300],
    ),
    bodyLarge: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
  ),
);
