import 'package:flutter/material.dart';

/// Equivalente del AppViewModel.kt de Android
/// Maneja el estado compartido de la aplicación usando ChangeNotifier
class AppViewModel extends ChangeNotifier {
  // Variables privadas para el estado interno
  String? _userName;
  String? _userEmail;
  String? _preferencia;
  bool _modoAvanzado = false;

  // Getters públicos para acceder a los datos
  String? get userName => _userName;
  String? get userEmail => _userEmail;
  String? get preferencia => _preferencia;
  bool get modoAvanzado => _modoAvanzado;

  // Métodos para actualizar el estado
  void setUserName(String? name) {
    _userName = name;
    notifyListeners(); // Notifica a todos los widgets que escuchan cambios
  }

  void setUserEmail(String? email) {
    _userEmail = email;
    notifyListeners();
  }

  void setPreferencia(String? pref) {
    _preferencia = pref;
    notifyListeners();
  }

  void setModoAvanzado(bool modoAvanzado) {
    _modoAvanzado = modoAvanzado;
    notifyListeners();
  }

  // Método para obtener un resumen de los datos del usuario
  String getResumenUsuario() {
    final nombre = _userName ?? "Usuario";
    final pref = _preferencia ?? "Ninguna";
    final modo = _modoAvanzado ? "Avanzado" : "Básico";
    
    return "Nombre: $nombre\nPreferencia: $pref\nModo: $modo";
  }

  // Método para limpiar todos los datos
  void clearData() {
    _userName = null;
    _userEmail = null;
    _preferencia = null;
    _modoAvanzado = false;
    notifyListeners();
  }
}