import 'package:flutter/material.dart';

class Inicio extends StatelessWidget {
  const Inicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Tu nombre y grupo requeridos
              const Text(
                'Jorge Dominguez 6J',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo),
              ),
              const SizedBox(height: 20),
              // Imagen superior (Logo del Wireframe 1)
              Container(
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.indigo[50],
                ),
                clipBehavior: Clip.antiAlias,
                child: Image.network(
                  'https://raw.githubusercontent.com/tu-usuario/tu-repo/main/logo_libreria.png',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const Center(
                    child: Icon(Icons.menu_book, size: 80, color: Colors.indigo),
                  ),
                ),
              ),
              const SizedBox(height: 40),
              // Campo Username
              TextField(
                decoration: InputDecoration(
                  hintText: 'username',
                  prefixIcon: const Icon(Icons.person_outline),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
              ),
              const SizedBox(height: 16),
              // Campo Password
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: '........',
                  prefixIcon: const Icon(Icons.lock_outline),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
              ),
              const SizedBox(height: 24),
              // Botón SIGN IN
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                onPressed: () {
                  // Navegación a la pantalla 2
                  Navigator.pushNamed(context, '/pantalla2');
                },
                child: const Text('SIGN IN',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 24),
              const Text('Or use other account',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 16),
              // Botones de redes sociales
              _socialButton('Social Network 1'),
              const SizedBox(height: 8),
              _socialButton('Social Network 2'),
              const SizedBox(height: 8),
              _socialButton('Social Network 3'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _socialButton(String text) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14),
        side: BorderSide(color: Colors.grey.shade300),
      ),
      onPressed: () {},
      child: Text(text, style: const TextStyle(color: Colors.black87)),
    );
  }
}