import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_view_model.dart';

/// Equivalente del SelectionFragment.kt
/// Página para mostrar elementos de selección (radio buttons, switches, checkboxes)
class SelectionPage extends StatefulWidget {
  const SelectionPage({super.key});

  @override
  State<SelectionPage> createState() => _SelectionPageState();
}

class _SelectionPageState extends State<SelectionPage> {
  String? _selectedOption;
  bool _checkboxValue = false;

  void _actualizarResumen() {
    // Actualizar preferencia en el ViewModel
    final viewModel = context.read<AppViewModel>();
    viewModel.setPreferencia(_selectedOption ?? "Ninguna");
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
            "Elementos de Selección",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            "Permiten elegir opciones: múltiples, exclusivas y estados.",
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 24),

          // Radio Buttons
          const Text(
            "Selecciona una opción:",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          
          RadioListTile<String>(
            title: const Text("Opción 1"),
            value: "Opción 1",
            groupValue: _selectedOption,
            onChanged: (value) {
              setState(() {
                _selectedOption = value;
              });
              _actualizarResumen();
            },
          ),
          
          RadioListTile<String>(
            title: const Text("Opción 2"),
            value: "Opción 2",
            groupValue: _selectedOption,
            onChanged: (value) {
              setState(() {
                _selectedOption = value;
              });
              _actualizarResumen();
            },
          ),
          
          const SizedBox(height: 24),

          // Switch (Modo Avanzado)
          Consumer<AppViewModel>(
            builder: (context, viewModel, child) {
              return SwitchListTile(
                title: const Text("Modo Avanzado"),
                subtitle: const Text("Habilitar funciones avanzadas"),
                value: viewModel.modoAvanzado,
                onChanged: (value) {
                  viewModel.setModoAvanzado(value);
                },
              );
            },
          ),
          
          const SizedBox(height: 16),

          // Checkbox
          CheckboxListTile(
            title: const Text("Opción adicional"),
            subtitle: const Text("Marcar para activar"),
            value: _checkboxValue,
            onChanged: (value) {
              setState(() {
                _checkboxValue = value ?? false;
              });
            },
          ),
          
          const SizedBox(height: 24),

          // Resumen de selecciones
          Consumer<AppViewModel>(
            builder: (context, viewModel, child) {
              final nombre = viewModel.userName ?? "Usuario";
              final pref = viewModel.preferencia ?? "Ninguna";
              final modo = viewModel.modoAvanzado ? "Avanzado" : "Básico";
              final check = _checkboxValue ? "Check activo" : "Check inactivo";
              
              return Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Resumen de selecciones:",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text("Nombre: $nombre"),
                    Text("Preferencia: $pref"),
                    Text("Modo: $modo"),
                    Text(check),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}