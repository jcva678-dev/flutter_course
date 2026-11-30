


import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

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
          // Navega a la pantalla anterior en la pila de navegación.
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
    final color_scheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        child: Wrap(
          spacing: 10,
          alignment: WrapAlignment.center,
          children: [
            ElevatedButton(
              onPressed:(){},
              child: const Text('Elevated Button'),
            ),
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
            // Custom Button
            const CustomButton(),
            IconButton(
              onPressed: (){},
              icon: const Icon(Icons.account_tree_rounded),
            ),
            IconButton(
              onPressed: (){},
              icon: const Icon(Icons.account_tree_rounded),
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(color_scheme.primary)
              )
            )
          ],
        )
      ),
    );
  }
}


class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key, 
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;


    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Material(
        color: colors.primary,
        child: InkWell(
          onTap: (){},
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: const Text("Hola mundo", style: TextStyle(color: Colors.white),),
          ),
        ),
      ),
    );
  }
}