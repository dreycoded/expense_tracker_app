import 'package:expense_tracker_app/screens/home_screen.dart';
import 'package:expense_tracker_app/splash_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        '/home': (context) => const HomeScreen(),
      },
      home: SplashScreen(),
    );
  }
}

