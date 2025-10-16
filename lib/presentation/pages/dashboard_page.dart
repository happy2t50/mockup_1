import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class StatCard extends StatelessWidget {
  final dynamic title;
  final dynamic value;
  final Color color;

  const StatCard({
    Key? key,
    required this.title,
    required this.value,
    required this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color.withOpacity(0.12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title.toString(),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              value.toString(),
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

class DashboardViewModel extends ChangeNotifier {
  final List<Map<String, dynamic>> stats = [
    {
      'title': 'Usuarios',
      'value': '1,234',
      'color': Colors.blue,
    },
    {
      'title': 'Ventas',
      'value': '\$12,345',
      'color': Colors.green,
    },
    {
      'title': 'Visitas',
      'value': '56,789',
      'color': Colors.orange,
    },
  ];

  // Example: methods to update stats and notify listeners
  void updateStat(int index, String newValue) {
    if (index >= 0 && index < stats.length) {
      stats[index] = {
        'title': stats[index]['title'],
        'value': newValue,
        'color': stats[index]['color'],
      };
      notifyListeners();
    }
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => DashboardViewModel(),
      child: Scaffold(
        appBar: AppBar(
          title: const Center(
            child: Text(
              'Dashboard de Estadísticas',
              style: TextStyle(color: Colors.white),
            ),
          ),
          backgroundColor: Colors.blueAccent,
        ),
        body: Consumer<DashboardViewModel>(
          builder: (context, viewModel, child) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  // Tarjetas de estadísticas
                  LayoutBuilder(
                    builder: (context, constraints) {
                      if (constraints.maxWidth > 600) {
                        // Layout para pantallas grandes (horizontal)
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Flexible(
                              flex: 5,
                              child: StatCard(
                                title: viewModel.stats[0]['title'],
                                value: viewModel.stats[0]['value'],
                                color: viewModel.stats[0]['color'],
                              ),
                            ),
                            const SizedBox(width: 16),
                            Flexible(
                              flex: 3,
                              child: StatCard(
                                title: viewModel.stats[1]['title'],
                                value: viewModel.stats[1]['value'],
                                color: viewModel.stats[1]['color'],
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: StatCard(
                                title: viewModel.stats[2]['title'],
                                value: viewModel.stats[2]['value'],
                                color: viewModel.stats[2]['color'],
                              ),
                            ),
                          ],
                        );
                      } else {
                        // Layout para pantallas pequeñas (vertical)
                        return Column(
                          children: [
                            StatCard(
                                title: viewModel.stats[0]['title'],
                                value: viewModel.stats[0]['value'],
                                color: viewModel.stats[0]['color'],
                              ),
                            const SizedBox(height: 16),
                            StatCard(
                                title: viewModel.stats[1]['title'],
                                value: viewModel.stats[1]['value'],
                                color: viewModel.stats[1]['color'],
                              ),
                            const SizedBox(height: 16),
                            StatCard(
                                title: viewModel.stats[2]['title'],
                                value: viewModel.stats[2]['value'],
                                color: viewModel.stats[2]['color'],
                              ),
                          ],
                        );
                      }
                    },
                  ),
                  const SizedBox(height: 32),
                  // Fila de botones
                  Wrap(
                    spacing: 8.0, // Espacio horizontal entre los botones
                    runSpacing: 8.0, // Espacio vertical entre las filas de botones
                    children: <Widget>[
                      ElevatedButton(
                        onPressed: () {},
                        child: const Text("Botón 1"),
                      ),
                      ElevatedButton(
                        onPressed: () {},
                        child: const Text("Botón 2"),
                      ),
                      ElevatedButton(
                        onPressed: () {},
                        child: const Text("Botón 3"),
                      ),
                      ElevatedButton(
                        onPressed: () {},
                        child: const Text("Botón 4"),
                      ),
                      ElevatedButton(
                        onPressed: () {},
                        child: const Text("Botón 5"),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
