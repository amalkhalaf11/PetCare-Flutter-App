import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const Color rastinBlack = Color(0xFF191627);
const Color platinum = Color(0xFFEDDDEC);
const Color royalPurple = Color(0xFF7658B2);
const Color lightYellow = Color(0xFFFAE39C);
const Color ming = Color(0xFF356974);
const Color white = Colors.white;

final ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  scaffoldBackgroundColor: white,

  iconTheme: const IconThemeData(color: Colors.black), 

  appBarTheme: const AppBarTheme(
  backgroundColor: white, 
  iconTheme: IconThemeData(color: Colors.black),
  titleTextStyle: TextStyle(
    color: Colors.black,
    fontSize: 20,
    fontWeight: FontWeight.bold,
  ),
  systemOverlayStyle: SystemUiOverlayStyle(
    statusBarColor: white,
    statusBarIconBrightness: Brightness.dark, 
  ),
),

  cardColor: ming,
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: lightYellow,
  ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: lightYellow,
    selectedItemColor: Colors.black,
    unselectedItemColor: Colors.grey,
    selectedLabelStyle: const TextStyle(color: Colors.black),
    unselectedLabelStyle: TextStyle(color: Colors.grey[700]),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: lightYellow,
      foregroundColor: Colors.black,
    ),
  ),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Colors.black),
    bodyMedium: TextStyle(color: Colors.black),
    titleLarge: TextStyle(color: Colors.black),
  ),
);

final ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: rastinBlack,

  iconTheme: const IconThemeData(color: Colors.white), 

  appBarTheme: const AppBarTheme(
  backgroundColor: rastinBlack, 
  iconTheme: IconThemeData(color: Colors.white),
  titleTextStyle: TextStyle(
    color: Colors.white,
    fontSize: 20,
    fontWeight: FontWeight.bold,
  ),
  systemOverlayStyle: SystemUiOverlayStyle(
    statusBarColor: rastinBlack,
    statusBarIconBrightness: Brightness.light, 
  ),
),

  cardColor: platinum,
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: royalPurple,
  ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: royalPurple,
    selectedItemColor: Colors.white,
    unselectedItemColor: Colors.grey,
    selectedLabelStyle: const TextStyle(color: Colors.white),
    unselectedLabelStyle: TextStyle(color: Colors.grey[300]),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: royalPurple,
      foregroundColor: Colors.white,
    ),
  ),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Colors.white),
    bodyMedium: TextStyle(color: Colors.white),
    titleLarge: TextStyle(color: Colors.white),
  ),
);
