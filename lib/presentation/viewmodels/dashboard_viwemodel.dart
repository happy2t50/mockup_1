import 'package:flutter/material.dart';

class DashboardViewModel extends ChangeNotifier {
  // Datos de ejemplo para las estadísticas
  final List<Map<String, dynamic>> _stats = [
    {'title': 'Ventas', 'value': '12,345', 'color': Colors.blue},
    {'title': 'Usuarios', 'value': '5,678', 'color': Colors.green},
    {'title': 'Ganancias', 'value': '98,765', 'color': Colors.orange},
  ];

  List<Map<String, dynamic>> get stats => _stats;

  // Lógica de negocio o para cargar datos si fuera necesario
  void loadDashboardData() {
    // Aquí iría la lógica para cargar datos de una API o base de datos
    // Por ahora, usamos datos estáticos.
    notifyListeners();
  }
}
