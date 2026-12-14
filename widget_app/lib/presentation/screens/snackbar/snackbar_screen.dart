import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Pantalla con ejemplos de SnackBar y diálogos de Material.
class SnackbarScreen extends StatelessWidget {

  static const String name = 'snackbar_screen';

  const SnackbarScreen({super.key});

  // El ScaffoldMessenger controla los SnackBars asociados a esta pantalla.
  void showCustonSnackBar( BuildContext context){
    // Evita que un SnackBar anterior siga visible al mostrar este.
    ScaffoldMessenger.of(context).clearSnackBars();

    // SnackBar muestra un mensaje temporal y puede incluir una acción opcional.
    final snackBar = SnackBar( 
            content: const Text('Este es un Snackbar de ejemplo'),
            action: SnackBarAction(
              label: 'Ok!',
              onPressed: (){},
            ),
            duration: const Duration(seconds: 2));
    
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  // showDialog presenta un diálogo modal encima de la pantalla actual.
  void openDialog(BuildContext context){
    showDialog(
      // El usuario debe cerrar el diálogo con uno de sus botones.
      barrierDismissible: false,
      context: context, 
      // El builder construye el contenido que aparecerá dentro del diálogo.
      builder: (context) =>  AlertDialog(
        title:  const Text('¿Estas seguro?'),
        content: const Text('Proident cupidatat adipisicing dolor Lorem aliqua. Aliqua excepteur consectetur anim sunt commodo elit cupidatat. Consectetur cupidatat commodo reprehenderit occaecat. Occaecat eu Lorem dolor qui sit eu. Nulla mollit labore enim esse sit minim sunt ad. Ex dolor excepteur tempor voluptate ut quis non. Cupidatat magna minim proident ex reprehenderit.'),
        actions:[
          TextButton(
            // GoRouter cierra la ruta modal del diálogo.
            onPressed: () => context.pop(), 
            child: const Text('Cancelar')
          ),
          FilledButton(
            onPressed: ()=> context.pop(),
            child: const Text('Aceptar'),
          )
        ]
      ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text('Snackbars y Diálogos'),
      ),

      body: Center(
        // Agrupa verticalmente las acciones de ejemplo en el centro.
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton.tonal(
              onPressed: (){
                // Abre el diálogo estándar de Flutter con información y licencias.
                showAboutDialog(
                  context: context,
                  children: [
                    const Text('Aliquip id do consequat Lorem. Adipisicing qui quis esse sunt qui aliqua aliquip officia veniam aute irure anim amet aute. Nostrud incididunt esse sint sit ea aliquip officia sunt ea veniam ea labore aliqua. Minim ea aliqua cupidatat occaecat. Consequat minim dolor sit in occaecat cupidatat fugiat. Do esse incididunt sit anim fugiat sunt sint eu minim magna dolor labore laborum.')
                  ]);
              }, 
              child: const Text('Licencias usadas')),

            FilledButton.tonal(
              onPressed: () => openDialog(context), 
              child: const Text('Mostrar diálogo'))
          ],
        )

      ),


      floatingActionButton: FloatingActionButton.extended(
        label: const Text('Mostrar Snackbar'),
        icon: const Icon(Icons.remove_red_eye_outlined),
        
        // Al tocarlo, solicita al ScaffoldMessenger mostrar el SnackBar.
        onPressed: () => showCustonSnackBar(context),
      ),
    );
  }
}
