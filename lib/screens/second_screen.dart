import 'package:flutter/material.dart';

/// Equivalente del SecondActivity.kt
/// Segunda pantalla que recibe datos y permite navegación de regreso
class SecondScreen extends StatelessWidget {
  final String? nombreUsuario;
  final String? correoUsuario;

  const SecondScreen({
    super.key,
    this.nombreUsuario,
    this.correoUsuario,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Segunda Pantalla"),
        backgroundColor: Colors.blue.shade600,
        foregroundColor: Colors.white,
        // El botón de regreso se agrega automáticamente
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Título de la pantalla
            const Text(
              "¡Bienvenido a la Segunda Pantalla!",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 16),
            
            const Text(
              "Esta pantalla demuestra la navegación entre pantallas y el paso de datos.",
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 32),

            // Mostrar datos recibidos
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.green.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.info, color: Colors.green.shade700),
                      const SizedBox(width: 8),
                      Text(
                        "Datos recibidos:",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.green.shade700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Nombre: ${nombreUsuario ?? "No especificado"}",
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Correo: ${correoUsuario ?? "No especificado"}",
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 32),

            // Botones de navegación
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  // Regresar a la pantalla anterior
                  Navigator.of(context).pop();
                },
                icon: const Icon(Icons.arrow_back),
                label: const Text("Regresar a Principal"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade600,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            
            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  // Cerrar esta pantalla completamente
                  Navigator.of(context).pop();
                },
                icon: const Icon(Icons.close),
                label: const Text("Finalizar Pantalla"),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red.shade600,
                  side: BorderSide(color: Colors.red.shade600),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),

            const Spacer(),

            // Información adicional
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "💡 Conceptos demostrados:",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text("• Navegación entre pantallas"),
                  const Text("• Paso de parámetros"),
                  const Text("• AppBar con botón de regreso"),
                  const Text("• Manejo del botón 'back'"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}