import 'package:material_ui/material_ui.dart';
import 'package:overlay_view_logger/overlay_register.dart';

void main() {
  runApp(const MainApp());
}

/// Página inicial do exemplo, com acesso à lista completa de registros.
class HomePage extends StatefulWidget {
  const new({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

/// Widget raiz do app, responsável por configurar tema e navegação.
class MainApp extends StatefulWidget {
  const new({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Custom Log Widget'),
        actions: [
          IconButton(
            tooltip: 'Ver todos os registros',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (context) => Scaffold(
                    appBar: AppBar(title: const Text('Registros')),
                    body: const OverlayAppView(),
                  ),
                ),
              );
            },
            icon: const Icon(Icons.article_outlined),
          ),
        ],
      ),
      body: Column(
        children: [
          const Center(child: Text('Custom Log Widget')),
          SizedBox(
            width: 100,
            height: 100,
            child: ColoredBox(
              color: Colors.red,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(const SnackBar(content: Text('Teste')));
                },
                child: const Text('Teste'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MainAppState extends State<MainApp> {
  final _logNavigation = LogOverlayNavigation();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorObservers: [_logNavigation],
      themeMode: ThemeMode.dark,
      home: const HomePage(),
      darkTheme: ThemeData.dark(useMaterial3: true),
      builder: _logNavigation.build,
    );
  }
}
