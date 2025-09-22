import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_view_model.dart';

/// Equivalente del ButtonsFragment.kt
/// Página para mostrar diferentes tipos de botones
class ButtonsPage extends StatelessWidget {
  const ButtonsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Título y descripción
          const Text(
            "Botones",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            "Los botones permiten al usuario realizar acciones.",
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 24),

          // Botón normal
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Botón normal pulsado")),
                );
              },
              child: const Text("Botón Normal"),
            ),
          ),
          const SizedBox(height: 16),

          // Botón con icono
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Botón con icono accionado")),
                );
              },
              icon: const Icon(Icons.star),
              label: const Text("Botón con Icono"),
            ),
          ),
          const SizedBox(height: 16),

          // Botón de solo icono
          Center(
            child: IconButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("IconButton accionado")),
                );
              },
              icon: const Icon(Icons.image),
              iconSize: 48,
              style: IconButton.styleFrom(
                backgroundColor: Colors.blue.shade100,
                foregroundColor: Colors.blue.shade700,
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Floating Action Button
          Center(
            child: FloatingActionButton(
              onPressed: () {
                // Navegar a la página de listas (simula el comportamiento del FAB original)
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("FAB presionado - Navegar a listas")),
                );
              },
              tooltip: "Ir a Listas",
              child: const Icon(Icons.list),
            ),
          ),
          const SizedBox(height: 24),

          // Mostrar nombre compartido
          Consumer<AppViewModel>(
            builder: (context, viewModel, child) {
              final userName = viewModel.userName;
              return Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.blue.shade200),
                ),
                child: Text(
                  "Nombre compartido: ${userName ?? "(sin definir)"}",
                  style: TextStyle(color: Colors.blue.shade700),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}