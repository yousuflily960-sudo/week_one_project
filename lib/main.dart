import 'package:flutter/material.dart';
import 'package:project_week_one/splash.dart';

void main() {
  runApp(const CourseApp());
}

class CourseApp extends StatelessWidget {
  const CourseApp({super.key});

  static const _backgroundColor = Color.fromARGB(255, 231, 247, 248);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: _backgroundColor,
        appBarTheme: const AppBarTheme(backgroundColor: _backgroundColor),
      ),
      home: const SplashScreen(),
    );
  }
}