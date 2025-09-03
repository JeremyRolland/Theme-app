import 'package:flutter/material.dart';

const Color kGold = Color(0xFFE0C64D);
const Color kLightGray = Color(0xFFC7CFCA);
const Color kOffWhite = Color(0xFFECF2F0);
const Color kSoftGreen = Color(0xFF8BA89A);
const Color kDarkGreen = Color(0xFF2D494C);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Thème personnalisé',
      theme: ThemeData(
        scaffoldBackgroundColor: kOffWhite,
        colorScheme: const ColorScheme(
          brightness: Brightness.light,
          primary: kGold,
          onPrimary: Colors.white,
          secondary: kSoftGreen,
          onSecondary: Colors.white,
          error: Colors.red,
          onError: Colors.white,
          background: kLightGray,
          onBackground: kDarkGreen,
          surface: Colors.white,
          onSurface: kDarkGreen,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: kDarkGreen,
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kGold,
            foregroundColor: Colors.white,
          ),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Accueil")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {},
          child: const Text("Bouton test"),
        ),
      ),
    );
  }
}
