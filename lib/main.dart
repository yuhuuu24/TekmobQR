import 'package:flutter/material.dart';

import 'pages/home_page.dart';

void main() {
  runApp(const LvyQrApp());
}

class LvyQrApp extends StatelessWidget {
  const LvyQrApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "LVY QR",
      theme: ThemeData(
        useMaterial3: true,

        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xff8D6E63),
          primary: const Color(0xff8D6E63),
          secondary: const Color(0xffA1887F),
          background: const Color(0xffFFF8E7),
        ),

        scaffoldBackgroundColor: const Color(0xffFFF8E7),

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xff8D6E63),
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xff8D6E63),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 55),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),

        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              color: Color(0xffD7CCC8),
            ),
          ),
        ),
      ),

      home: const HomePage(),
    );
  }
}