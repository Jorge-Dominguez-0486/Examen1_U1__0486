import 'package:flutter/material.dart';

class Pantalla3 extends StatelessWidget {
  const Pantalla3({super.key});

  @override
  Widget build(BuildContext context) {
    // Lista de datos de ejemplo para la librería cristiana
    final libros = [
      {'titulo': 'El Progreso del Peregrino', 'autor': 'John Bunyan', 'imagen': 'https://raw.githubusercontent.com/Jorge-Dominguez-0486/imagenes-para-flutter-6J-11-02-2026/refs/heads/main/libreria1.png'},
      {'titulo': 'Una Vida con Propósito', 'autor': 'Rick Warren', 'imagen': 'https://raw.githubusercontent.com/Jorge-Dominguez-0486/imagenes-para-flutter-6J-11-02-2026/refs/heads/main/517Sc39WYUL._SX355_BO1_204_203_200.jpg'},
      {'titulo': 'Mero Cristianismo', 'autor': 'C.S. Lewis', 'imagen': 'https://raw.githubusercontent.com/Jorge-Dominguez-0486/imagenes-para-flutter-6J-11-02-2026/refs/heads/main/libro1.png'},
      {'titulo': 'El Poder de la Oración', 'autor': 'E.M. Bounds', 'imagen': 'https://raw.githubusercontent.com/Jorge-Dominguez-0486/imagenes-para-flutter-6J-11-02-2026/refs/heads/main/libreria3.png'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo de Libros'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: libros.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  // Cuadro de imagen
                  Container(
                    width: 90,
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.amber[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.network(
                      libros[index]['imagen']!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => 
                        const Center(child: Icon(Icons.book, size: 40, color: Colors.amber)),
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Líneas de texto
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          libros[index]['titulo']!,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.indigo),
                        ),
                        const SizedBox(height: 8),
                        Text('Por: ${libros[index]['autor']}', style: TextStyle(color: Colors.grey[700])),
                        const SizedBox(height: 12),
                        Container(height: 1, width: double.infinity, color: Colors.grey[300]),
                        const SizedBox(height: 8),
                        const Text('Disponible en stock', style: TextStyle(color: Colors.teal, fontSize: 12, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
      // Barra de navegación inferior igual a la Pantalla 2
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1, // Resalta "Catálogo" porque estamos en la Pantalla 3
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey[600],
        type: BottomNavigationBarType.fixed, // Importante para que se vean los 4 items
        onTap: (index) {
          if (index == 0) {
            Navigator.pop(context); // Regresa a la pantalla anterior (Inicio/Progreso)
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: 'Catálogo'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Ajustes'),
        ],
      ),
    );
  }
}