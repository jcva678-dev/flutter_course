import 'package:flutter/material.dart';
import 'package:widget_app/config/menu/menu_items.dart';
import 'package:go_router/go_router.dart';

/// Pantalla inicial de la app: presenta el menú de ejemplos.
class HomeScreen extends StatelessWidget {

  static const String name = 'home_screen';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter + Material 3')),
      body: _HomeView(),
    );
  }
}

// Widget privado porque solo se usa para construir esta pantalla.
class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    // builder crea las filas bajo demanda, en lugar de construir toda la lista.
    return ListView.builder(
      itemCount: appMenuItems.length,
      itemBuilder: (context, index) {
        // Cada índice selecciona los datos de una opción del menú.
        final menuItem = appMenuItems[index];

        return _CustomListTile(menuItem: menuItem);
      },
    );
  }
}

class _CustomListTile extends StatelessWidget {
  const new({required this.menuItem});

  final MenuItem menuItem;

  @override
  Widget build(BuildContext context) {
    // Lee la paleta del tema más cercano para mantener los colores consistentes.
    final colors = Theme.of(context).colorScheme;

    return ListTile(
      leading: Icon(menuItem.icon, color: colors.primary),
      trailing: Icon(Icons.arrow_forward_ios_rounded, color: colors.primary),
      title: Text(menuItem.title),
      subtitle: Text(menuItem.subTitle),
      onTap: () {
        // Opcion1
        // Navigator.of(context).push(
        //   MaterialPageRoute<void>(
        //     builder: (context) => 
        //     const ButtonsScreen()),
        // );
        // Opcion2
        //Navigator.pushNamed(context, menuItem.link);
        // Opcion3
        context.push(menuItem.link);
        // Opcion4
        // context.pushNamed(name)
      },
    );
  }
}
