import 'package:flutter/material.dart';

class UiControlsScreen extends StatelessWidget {
  static const String name = 'ui_controls_screen';

  const UiControlsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('UI Controls')),
      body: _UiControlView(),
    );
  }
}

class _UiControlView extends StatefulWidget {
  const _UiControlView();

  @override
  State<_UiControlView> createState() => _UiControlViewState();
}

enum Transportation { car, plane, boat, submarine }

class _UiControlViewState extends State<_UiControlView> {
  bool isDeveloperMode = true;
  bool wantsBreakfast = false;
  bool wantsLunch = false;
  bool wantsDinner = false;
  Transportation selectedTransportation = Transportation.car;

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const ClampingScrollPhysics(),

      children: [
        SwitchListTile(
          title: Text('Developer Mode'),
          subtitle: Text('Controles adicionales'),
          value: isDeveloperMode,
          onChanged: (value) => setState(() {
            isDeveloperMode = !isDeveloperMode;
          }),
        ),

        ExpansionTile(
          title: const Text('Vehículos de transporte'),
          subtitle: Text('$selectedTransportation'),
          children: [
            RadioGroup<Transportation>(
              groupValue: selectedTransportation,
              onChanged: (value) {
                if (value == null) return;

                setState(() {
                  selectedTransportation = value;
                });
              },
              child: const Column(
                children: [
                  RadioListTile<Transportation>(
                    value: Transportation.car,
                    title: Text('Carro'),
                  ),
                  RadioListTile<Transportation>(
                    value: Transportation.plane,
                    title: Text('Avión'),
                  ),
                  RadioListTile<Transportation>(
                    value: Transportation.boat,
                    title: Text('Barco'),
                  ),
                  RadioListTile<Transportation>(
                    value: Transportation.submarine,
                    title: Text('Submarino'),
                  ),
                ],
              ),
            ),
          ],
        ),

        CheckboxListTile(
          value: wantsBreakfast,
          title: Text('Desayuno?'),
          onChanged: (value) => setState(() {
            wantsBreakfast = !wantsBreakfast;
          }),
        ),
        CheckboxListTile(
          value: wantsLunch,
          title: Text('Almuerzo?'),
          onChanged: (value) => setState(() {
            wantsLunch = !wantsLunch;
          }),
        ),
        CheckboxListTile(
          value: wantsDinner,
          title: Text('Cena?'),
          onChanged: (value) => setState(() {
            wantsDinner = !wantsDinner;
          }),
        ),
      ],
    );
  }
}
