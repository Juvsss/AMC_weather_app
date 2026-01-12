import 'package:flutter/material.dart';
import 'screens/weather_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SKY CAST',
      theme: ThemeData(
        // Set the entire app to a dark brightness
        brightness: Brightness.dark,

        // Match the background to the pure black of your screen
        scaffoldBackgroundColor: Colors.black,

        // Primary branding color is Cyan
        primaryColor: Colors.cyan,

        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.cyan,
          brightness: Brightness.dark,
          surface: Colors.black,
        ),

        // Global Text Styling
        textTheme: const TextTheme(
          displayLarge: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          bodyLarge: TextStyle(color: Colors.white),
          bodyMedium: TextStyle(color: Colors.white70),
        ),

        // Styling the AppBar globally
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          elevation: 0,
          titleTextStyle: TextStyle(
            color: Colors.cyan,
            fontSize: 20,
            fontWeight: FontWeight.w900,
            letterSpacing: 4,
          ),
          iconTheme: IconThemeData(color: Colors.cyan),
        ),

        useMaterial3: true,
      ),
      home: const WeatherScreen(),
    );
  }
}
