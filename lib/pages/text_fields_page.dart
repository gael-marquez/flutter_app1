import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_view_model.dart';

/// Equivalente del TextFieldsFragment.kt
/// Página para mostrar y trabajar con campos de texto
class TextFieldsPage extends StatefulWidget {
  const TextFieldsPage({super.key});

  @override
  State<TextFieldsPage> createState() => _TextFieldsPageState();
}

class _TextFieldsPageState extends State<TextFieldsPage> {
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  String _previewNombre = "";

  @override
  void dispose() {
    _nombreController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _guardar() {
    final nombre = _nombreController.text.trim();
    final email = _emailController.text.trim();
    
    if (nombre.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Ingresa un nombre")),
      );
      return;
    }

    // Guardar en el ViewModel compartido
    final viewModel = context.read<AppViewModel>();
    viewModel.setUserName(nombre);
    viewModel.setUserEmail(email);
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Guardado: $nombre / $email")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Título y descripción
          const Text(
            "Campos de Texto (TextField)",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            "Permiten ingresar información del usuario como nombre o correo.",
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 24),

          // Campo de nombre
          TextField(
            controller: _nombreController,
            decoration: const InputDecoration(
              labelText: "Nombre",
              hintText: "Ingresa tu nombre",
              border: OutlineInputBorder(),
            ),
            onChanged: (text) {
              setState(() {
                _previewNombre = "Nombre temporal: $text";
              });
            },
          ),
          const SizedBox(height: 8),
          
          // Preview del nombre
          Text(
            _previewNombre,
            style: const TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
          ),
          const SizedBox(height: 16),

          // Campo de email
          TextField(
            controller: _emailController,
            decoration: const InputDecoration(
              labelText: "Email",
              hintText: "correo@ejemplo.com",
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _guardar(),
          ),
          const SizedBox(height: 24),

          // Botón guardar
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _guardar,
              child: const Text("Guardar"),
            ),
          ),
          const SizedBox(height: 16),

          // Mostrar datos guardados
          Consumer<AppViewModel>(
            builder: (context, viewModel, child) {
              final userName = viewModel.userName;
              if (userName != null && userName.isNotEmpty) {
                return Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.green.shade200),
                  ),
                  child: Text(
                    "Nombre guardado compartido: $userName",
                    style: TextStyle(color: Colors.green.shade700),
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }
}