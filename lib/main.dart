import 'package:flutter/material.dart';
import 'package:urbex_app_android/core/update/updater_service.dart';
import 'package:urbex_app_android/features/map/map_view.dart';

void main() {
  runApp(const UrbexApp());
}

class UrbexApp extends StatelessWidget {
  const UrbexApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Urbex',
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey.shade700),
        scaffoldBackgroundColor: Colors.grey.shade100,
        useMaterial3: true,
      ),
      home: const RootShell(),
    );
  }
}

class RootShell extends StatefulWidget {
  const RootShell({super.key});

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  int _index = 0;
  final UpdaterService _updater = UpdaterService();
  bool _updateDialogShown = false;

  final List<Widget> _pages = const <Widget>[
    PlaceholderPage(label: 'Home'),
    MapView(),
    PlaceholderPage(label: 'Social'),
    PlaceholderPage(label: 'Perfil'),
    PlaceholderPage(label: 'Tienda'),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkForUpdateInteractive();
    });
  }

  Future<void> _checkForUpdateInteractive() async {
    if (_updateDialogShown) return;
    UpdateInfo? info;
    try {
      info = await _updater.checkForUpdate();
    } catch (_) {
      return;
    }
    if (!mounted || info == null) return;

    _updateDialogShown = true;
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: const Text('Actualizacion disponible'),
          content: Text(
            'Version instalada: ${info!.currentVersion}\n'
            'Nueva version: ${info.latestVersion}\n\n'
            'Quieres actualizar ahora?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Mas tarde'),
            ),
            ElevatedButton(
              onPressed: () async {
                Navigator.of(context).pop();
                try {
                  await _updater.checkAndUpdate();
                } catch (_) {
                  if (!mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('No se pudo actualizar')),
                  );
                }
              },
              child: const Text('Actualizar'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.map_outlined), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.groups_outlined), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.store_outlined), label: ''),
        ],
      ),
    );
  }
}

class PlaceholderPage extends StatelessWidget {
  final String label;
  const PlaceholderPage({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        label,
        style: Theme.of(context)
            .textTheme
            .headlineMedium
            ?.copyWith(color: Colors.blueGrey.shade800),
      ),
    );
  }
}
