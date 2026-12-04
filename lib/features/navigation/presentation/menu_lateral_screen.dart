import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../usuaris/presentation/llistat_llarg_screen.dart';

class MenuLateralScreen extends StatefulWidget {
  const MenuLateralScreen({super.key});

  @override
  State<MenuLateralScreen> createState() => _MenuLateralScreenState();
}

class _MenuLateralScreenState extends State<MenuLateralScreen> {
  int _index = 0;
  bool _vullRebreInformacio = false;
  bool _mostrarContrasenya = false;

  static const _titols = ['Inici', 'Llistat', 'Perfil'];

  void _seleccionar(int index) {
    setState(() => _index = index);
    Navigator.pop(context); // tanca el drawer
  }

  Widget _pagina() {
    switch (_index) {
      case 0:
        return const Center(
          child: Text('Pantalla inici', style: TextStyle(fontSize: 24)),
        );
      case 1:
        return const LlistatLlargScreen(mostrarAppBar: false);
      default:
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Perfil',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Nom i cognoms',
                      border: OutlineInputBorder(),
                    ),
                    textInputAction: TextInputAction.next,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Introdueix el teu nom';
                      }
                      if (value.trim().length < 5) {
                        return 'El nom ha de tenir com a mínim 5 caràcters';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'Correu electronic',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      final correu = value?.trim() ?? '';
                      if (!RegExp(r'[^\s@]+@[^\s@]+\.[a-zA-Z]{2,}$')
                          .hasMatch(correu)) {
                        return 'Formato de correo incorrecto';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Contrasenya',
                      border: const OutlineInputBorder(),
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _mostrarContrasenya = !_mostrarContrasenya;
                          });
                        },
                        icon: Icon(
                          _mostrarContrasenya
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        tooltip: _mostrarContrasenya ? 'Amagar' : 'Mostrar',
                      ),
                    ),
                    obscureText: !_mostrarContrasenya,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      final longitud = value?.length ?? 0;
                      if (longitud < 7 || longitud > 25) {
                        return 'Longitud entre 7 i 25 caràcters';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    decoration: const InputDecoration(
                      labelText: 'Telefon',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.phone,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: 20),
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: 'Idioma',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'ES', child: Text('Espanyol')),
                      DropdownMenuItem(value: 'CA', child: Text('Catala')),
                      DropdownMenuItem(value: 'FR', child: Text('Frances')),
                    ],
                    onChanged: (value) {},
                  ),
                  const SizedBox(height: 20),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    title: const Text('Vull rebre informació'),
                    value: _vullRebreInformacio,
                    onChanged: (value) {
                      setState(() {
                        _vullRebreInformacio = value ?? false;
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {},
                    child: const Text('Confirmar els canvis'),
                  ),
                ],
              ),
            ),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Menú lateral · ${_titols[_index]}'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
              ),
              child: const Align(
                alignment: Alignment.bottomLeft,
                child: Text('Menú', style: TextStyle(fontSize: 24)),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Inici'),
              selected: _index == 0,
              onTap: () => _seleccionar(0),
            ),
            ListTile(
              leading: const Icon(Icons.list),
              title: const Text('Llistat'),
              selected: _index == 1,
              onTap: () => _seleccionar(1),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Perfil'),
              selected: _index == 2,
              onTap: () => _seleccionar(2),
            ),
          ],
        ),
      ),
      body: _pagina(),
    );
  }
}
