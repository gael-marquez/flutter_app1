import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_view_model.dart';
import '../pages/text_fields_page.dart';
import '../pages/buttons_page.dart';
import '../pages/selection_page.dart';
import '../pages/list_page.dart';
import '../pages/info_page.dart';
import 'second_screen.dart';

/// Equivalente del MainActivity.kt
/// Pantalla principal con BottomNavigationBar que gestiona los fragments/páginas
class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // Lista de páginas que corresponden a los fragments de Android
  final List<Widget> _pages = [
    const TextFieldsPage(),
    const ButtonsPage(),
    const SelectionPage(),
    const ListPage(),
    const InfoPage(),
  ];

  // Títulos para el AppBar
  final List<String> _titles = [
    'Campos de Texto',
    'Botones',
    'Selección',
    'Listas',
    'Información',
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _navigateToSecondScreen() {
    final viewModel = context.read<AppViewModel>();
    final nombre = viewModel.userName ?? "";
    final correo = viewModel.userEmail ?? "";
    
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => SecondScreen(
          nombreUsuario: nombre,
          correoUsuario: correo,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        backgroundColor: Colors.blue[600],
        foregroundColor: Colors.white,
        elevation: 4,
        actions: [
          // Botón para navegar a la segunda pantalla
          IconButton(
            icon: const Icon(Icons.arrow_forward),
            onPressed: _navigateToSecondScreen,
            tooltip: "Ir a Segunda Pantalla",
          ),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.blue[600],
        unselectedItemColor: Colors.grey[600],
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.text_fields),
            label: 'Texto',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.smart_button),
            label: 'Botones',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.check_circle),
            label: 'Selección',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: 'Listas',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info),
            label: 'Info',
          ),
        ],
      ),
      // Floating Action Button (solo visible en ciertos tabs si se desea)
      floatingActionButton: _selectedIndex == 1 // Solo en la página de botones
          ? FloatingActionButton(
              onPressed: () {
                setState(() {
                  _selectedIndex = 3; // Navegar a la página de listas
                });
              },
              tooltip: "Ir a Listas",
              child: const Icon(Icons.list),
            )
          : null,
    );
  }
}