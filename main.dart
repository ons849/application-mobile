import 'package:flutter/material.dart';

// Classe Firebase simulée
class Firebase {
  static Future<void> initializeApp({Map<String, dynamic>? options}) async {
    await Future.delayed(Duration(milliseconds: 500));
  }
}

void main() async {
  // Initialiser Flutter
  WidgetsFlutterBinding.ensureInitialized();

  // Initialiser Firebase (simulation)
  await Firebase.initializeApp();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Votre Application',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bienvenue')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Application initialisée avec succès!',
              style: TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Navigation vers d'autres pages
              },
              child: const Text('Continuer'),
            ),
          ],
        ),
      ),
    );
  }
}
