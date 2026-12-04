import 'package:flutter/material.dart';
import '../../navigation/presentation/menu_lateral_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pantalla principal'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Carregant dades...', style: TextStyle(fontSize: 24)),
              const SizedBox(height: 32),

              FilledButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MenuLateralScreen(),
                    ),
                  );
                },
                child: const Text('Menú lateral'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
