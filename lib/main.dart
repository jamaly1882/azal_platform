import 'package:flutter/material.dart';

void main() {
  runApp(const AzalSoftApp());
}

class AzalSoftApp extends StatelessWidget {
  const AzalSoftApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Azal Soft',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF17BED0),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: const Color(0xFF071A2C),
      appBar: AppBar(
        backgroundColor: const Color(0xFF071A2C),
        title: const Text('Azal Soft'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.auto_awesome,
                  size: 56,
                  color: Color(0xFF2DD0DC),
                ),
                const SizedBox(height: 24),
                Text(
                  'Digital solutions that make a difference.',
                  textAlign: TextAlign.center,
                  style: textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'We turn ideas into smart technology solutions that help '
                  'organizations evolve and make people\'s lives easier.',
                  textAlign: TextAlign.center,
                  style: textTheme.bodyLarge?.copyWith(
                    height: 1.6,
                    color: const Color(0xFFB7C9D1),
                  ),
                ),
                const SizedBox(height: 32),
                FilledButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Explore Our Projects'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
