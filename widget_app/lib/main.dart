import 'package:flutter/material.dart';
import 'package:widget_app/config/router/app_router.dart';
import 'package:widget_app/config/theme/app_theme.dart';

// Punto de entrada: monta el widget raíz de la aplicación.
void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp centraliza el tema y la pantalla inicial de la app.
    return MaterialApp.router(
      title: 'Flutter widgets',
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
      // El tema se comparte con los widgets descendientes mediante Theme.of.
      theme: AppTheme(selectedColor: 3).getTheme(),
      
    );
  }
}
