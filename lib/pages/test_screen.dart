import 'package:flutter/material.dart';
import '../widgets/molecules/info_row.dart';
import '../widgets/molecules/action_chip.dart';

class TestScreen extends StatelessWidget {
  const TestScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Prueba de mis Moléculas'),
        backgroundColor: Colors.indigo,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text(
            'Prueba de Fila de Información:',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          // aqui uso la molécula InfoRow varias veces
          InfoRow(
            icon: Icons.person,
            title: 'Editar Perfil',
            subtitle: 'debes actualizar tu nombre',
          ),
          const Divider(),
          InfoRow(
            icon: Icons.notifications,
            title: 'Notificaciones',
            subtitle: 'Configura tus alertas',
            onPressed: () {
              print('Presionado Notificaciones');
            },
          ),
          const Divider(),
          InfoRow(
            icon: Icons.logout,
            title: 'Cerrar Sesión',
            onPressed: () {
              print('Presionado Cerrar Sesión');
            },
          ),
          const SizedBox(height: 40),
          const Text(
            'Prueba de Chips de Acción:',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),
          // aca uso Wrap para que los chips pasen abajo si no entran
          Wrap(
            spacing: 12.0,
            runSpacing: 12.0,
            children: [
              // aca uso la molécula CustomActionChip varias veces
              CustomActionChip(
                text: 'Aceptado',
                icon: Icons.check_circle,
                backgroundColor: Colors.green.shade600,
                onPressed: () {
                  print('Chip Aceptado');
                },
              ),
              CustomActionChip(
                text: 'Información', // prueba de chip sin ícono
                backgroundColor: Colors.deepPurple,
                onPressed: () {
                  print('Chip Información');
                },
              ),
              CustomActionChip(
                text: 'Rechazado',
                icon: Icons.add,
                backgroundColor: Colors.red.shade600,
                onPressed: () {
                  print('Chip Rechazado');
                },
              ),
              CustomActionChip(
                text: 'Pendiente',
                icon: Icons.hourglass_top,
                backgroundColor: Colors.orange.shade700,
                onPressed: () {
                  print('Chip Pendiente');
                },
              ),
            ],
          )
        ],
      ),
    );
  }
}