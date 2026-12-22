

import 'package:flutter/material.dart';

/// Datos que necesita la interfaz para representar una opción del menú.
class MenuItem{  

  final String title;
  final String subTitle;
  final String link;
  final IconData icon;

  // Al ser inmutable, puede crearse como constante junto con la lista del menú.
  const MenuItem({
    required this.title,
    required this.subTitle,
    required this.link,
    required this.icon
  });

  

}

// Lista de opciones disponible para que la pantalla construya sus filas.
const appMenuItems = <MenuItem>[
    MenuItem(
      title: 'Botones',
      subTitle: 'Varios botones en Flutter',
      link: '/buttons',
      icon: Icons.smart_button_outlined
    ),
    MenuItem(
      title: 'Tarjetas',
      subTitle: 'Un contenedor estilizado',
      link: '/cards',
      icon: Icons.credit_card
    ),
    MenuItem(
      title: "Progress Indicators",
      subTitle: "Generales y controlados",
      link: "/progress",
      icon: Icons.refresh_rounded
    ),
    MenuItem(
      title: 'Snackbars y diàlogos', 
      subTitle: 'Generales y controlados', 
      link: '/snackbar_screen', 
      icon: Icons.info_outlined),

      MenuItem(
        title: 'Animated Container',
        subTitle: 'Stateful widget animado',
        link: '/animated',
        icon: Icons.check_box_outline_blank_rounded
      ),
      MenuItem(
        title: 'UI Controls + Tiles',
        subTitle: 'Una serie de controles de Flutter',
        link: '/ui-controls',
        icon: Icons.car_rental_outlined
      )
  ];
