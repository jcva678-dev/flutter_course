import 'package:flutter/material.dart';
import 'package:widget_app/config/theme/app_theme.dart';
import 'package:widget_app/presentation/screens/buttons/buttons_screen.dart';
import 'package:widget_app/presentation/screens/cards/cards_screen.dart';
import 'package:widget_app/presentation/screens/home/home_screen.dart';

// Punto de entrada: monta el widget raíz de la aplicación.
void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp centraliza el tema y la pantalla inicial de la app.
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // El tema se comparte con los widgets descendientes mediante Theme.of.
      theme: AppTheme(selectedColor: 3).getTheme(),
      home: HomeScreen(),
      routes: {
        '/buttons': (context) => const ButtonsScreen(),
        '/cards': (context) => const CardsScreen(),
      },
    );
  }
}
