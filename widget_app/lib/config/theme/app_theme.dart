

import 'package:flutter/material.dart';

// Colores disponibles para elegir la semilla del esquema visual.
const colorList = <Color>[
  Colors.red,
  Colors.green,
  Colors.blue,
  Colors.teal,
  Colors.purple,
  Colors.orange,
  Colors.yellow,
];

class AppTheme {
  // Índice del color que se usará para generar la paleta de Material 3.
  final int selectedColor;

  // Evita índices negativos o mayores al tamaño de colorList.
  AppTheme({this.selectedColor=0}
  ): assert( selectedColor >= 0 && selectedColor < colorList.length, 
  'selectedColor must be between 0 and ${colorList.length - 1}');

  // Construye el ThemeData que MaterialApp aplica a toda la interfaz.
  ThemeData getTheme() => ThemeData(
    useMaterial3: true,
    // Flutter genera el resto del ColorScheme a partir de este color.
    colorSchemeSeed: colorList[selectedColor],
    appBarTheme: const AppBarTheme(
      centerTitle: false,
    )
  );
}
