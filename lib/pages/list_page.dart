import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_view_model.dart';

/// Equivalente del ListFragment.kt
/// Página para mostrar listas (ListView/RecyclerView)
class ListPage extends StatelessWidget {
  const ListPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Lista de elementos (equivalente al adapter de Android)
    final List<String> items = List.generate(10, (index) => "Elemento ${index + 1}");

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Título y descripción
          const Text(
            "Listas (ListView)",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            "Muestran colecciones desplazables.",
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 24),

          // Lista expandible
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue.shade100,
                      child: Text(
                        "${index + 1}",
                        style: TextStyle(color: Colors.blue.shade700),
                      ),
                    ),
                    title: Text(item),
                    subtitle: Text("Descripción del $item"),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      // Equivalente al onClick del adapter original
                      final viewModel = context.read<AppViewModel>();
                      final nombre = viewModel.userName ?? "Usuario";
                      
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("$nombre tocó $item"),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}