


import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Pantalla de ejemplo para comparar los botones que ofrece Material.
class ButtonsScreen extends StatelessWidget {

  static const String name = 'buttons_screen';
  const ButtonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buttons Screen'),
      ),
      body: _ButtonsView(),
      floatingActionButton:FloatingActionButton(
        onPressed: () {
          // GoRouter quita la pantalla actual de la pila y vuelve a la anterior.
          context.pop();
        },
        child: const Icon(Icons.arrow_back_ios_new_rounded),
      ) ,
    );
  }
}

class _ButtonsView extends StatelessWidget {
  const _ButtonsView();

  @override
  Widget build(BuildContext context) {
    // Usa los colores del tema activo en lugar de fijar una paleta aquí.
    final colorScheme = Theme.of(context).colorScheme;
    return SizedBox(
      // Le da a Wrap todo el ancho disponible para que pueda centrar su contenido.
      width: double.infinity,
      child: Padding(
        // Separación interior entre los límites del área y los botones.
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        // Wrap crea una nueva fila cuando sus hijos ya no caben en el ancho.
        child: Wrap(
          spacing: 10,
          alignment: WrapAlignment.center,
          children: [
            ElevatedButton(
              onPressed:(){},
              child: const Text('Elevated Button'),
            ),
            // Un callback null desactiva el botón y Flutter aplica su estilo inactivo.
            ElevatedButton(
              onPressed: null ,
              child: const Text('Disabled Button'),
            ),
            ElevatedButton.icon(
              onPressed: (){},
              icon: const Icon(Icons.access_alarm_rounded),
              label: const Text('Elevated Button with Icon'),
            ),
            FilledButton(
              onPressed: (){},
              child: const Text('Filled Button'),
            ),
            FilledButton.icon(
              onPressed: (){},
              icon: const Icon(Icons.accessibility_sharp),
              label: const Text('Filled Button with Icon'),
            ),
            OutlinedButton(
              onPressed: (){},
              child: const Text('Outlined Button'),
            ),
            OutlinedButton.icon(
              onPressed: (){},
              icon: const Icon(Icons.sports_esports_rounded),
              label: const Text('Outlined Button with Icon'),
            ),
            TextButton(
              onPressed: (){},
              child: const Text('Text Button'),
            ),
            TextButton.icon(
              onPressed: (){},
              icon: const Icon(Icons.terminal_rounded),
              label: const Text('Text Button with Icon'),
            ),
            // Ejemplo propio: combina superficie, ripple y esquinas redondeadas.
            const CustomButton(),
            IconButton(
              onPressed: (){},
              icon: const Icon(Icons.account_tree_rounded),
            ),
            IconButton(
              onPressed: (){},
              icon: const Icon(Icons.account_tree_rounded),
              style: ButtonStyle(
                // WidgetStatePropertyAll mantiene este color en todos los estados.
                backgroundColor: WidgetStatePropertyAll(colorScheme.primary)
              )
            )
          ],
        )
      ),
    );
  }
}


// Botón compuesto con widgets básicos, en vez de usar un botón Material prefabricado.
class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key, 
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;


    // Recorta la superficie y el efecto de tinta para que sigan las esquinas curvas.
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Material(
        // Material es la superficie donde InkWell dibuja su animación de toque.
        color: colors.primary,
        child: InkWell(
          onTap: (){},
          child: Padding(
            // Padding aumenta el área táctil y deja espacio alrededor del texto.
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: const Text("Hola mundo", style: TextStyle(color: Colors.white),),
          ),
        ),
      ),
    );
  }
}
