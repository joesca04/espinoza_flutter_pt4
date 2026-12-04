import 'package:flutter/material.dart';

import '../domain/usuaris.dart';
import 'usuari_card.dart';

class LlistatLlargScreen extends StatelessWidget {
  const LlistatLlargScreen({super.key, this.mostrarAppBar = true});

  // Si és false, no es dibuixa l'AppBar (per quan s'incrusta dins d'un altre Scaffold)
  final bool mostrarAppBar;

  @override
  Widget build(BuildContext context) {
    final List<Usuaris> usuaris = List.generate(
      100,
      (index) => Usuaris(
        nom: 'Usuari ${index + 1}',
        email: 'usuari${index + 1}@gmail.com',
      ),
    );

    return Scaffold(
      appBar: mostrarAppBar
          ? AppBar(
              title: const Text('Llistat llarg'),
              backgroundColor: Theme.of(context).colorScheme.inversePrimary,
            )
          : null,
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: usuaris.length,
        itemBuilder: (BuildContext context, int index) {
          return UsuariCard(usuari: usuaris[index]);
        },
      ),
    );
  }
}