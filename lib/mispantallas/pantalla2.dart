import 'package:flutter/material.dart';

class Pantalla2 extends StatelessWidget {
  const Pantalla2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Progreso Espiritual'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. SECCIÓN SUPERIOR: Imagen izquierda y 3 líneas de texto a la derecha
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 100,
                  height: 100,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.amber[100],
                  ),
                  child: Image.network(
                    'https://raw.githubusercontent.com/Jorge-Dominguez-0486/imagenes-para-flutter-6J-11-02-2026/main/libreria2.png',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const Center(child: Icon(Icons.image, size: 50, color: Colors.amber)),
                  ),
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Lectura actual', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      SizedBox(height: 8),
                      Text('La Biblia en un año'),
                      SizedBox(height: 8),
                      Text('Antiguo Testamento', style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 24), 

            // ==========================================
            // 2. SECCIÓN DE LOS DOS INTERRUPTORES
            // ==========================================
            
            // PRIMER BOTÓN INTERRUPTOR (Activado)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Recordatorio diario', style: TextStyle(fontSize: 16)),
                Switch(
                  value: true, 
                  onChanged: (val) {}, 
                  activeColor: Colors.indigo,
                ),
              ],
            ),
            
            const SizedBox(height: 8), 

            // SEGUNDO BOTÓN INTERRUPTOR (Desactivado)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Notificaciones de ofertas', style: TextStyle(fontSize: 16)),
                Switch(
                  value: false, 
                  onChanged: (val) {}, 
                  activeColor: Colors.indigo,
                ),
              ],
            ),
            // ==========================================
            
            const SizedBox(height: 24), 

            // 3. SECCIÓN DEL CÍRCULO: 92% a la izquierda y 4 líneas a la derecha
            Row(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      height: 110,
                      width: 110,
                      child: CircularProgressIndicator(
                        value: 0.92, // 92%
                        strokeWidth: 12,
                        backgroundColor: Colors.grey[200],
                        color: Colors.teal,
                      ),
                    ),
                    const Text(
                      '92%',
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.teal),
                    ),
                  ],
                ),
                const SizedBox(width: 20),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Meta semanal', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      SizedBox(height: 8),
                      Text('Días consecutivos: 15'),
                      SizedBox(height: 8),
                      Text('Capítulos leídos: 45'),
                      SizedBox(height: 8),
                      Text('Tiempo de lectura: 120 min', style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // 4. SECCIÓN INFERIOR: 2 Recuadros grandes horizontales
            Container(
              height: 100,
              width: double.infinity,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade400, width: 1.5),
              ),
              child: Image.network(
                'https://raw.githubusercontent.com/Jorge-Dominguez-0486/imagenes-para-flutter-6J-11-02-2026/main/libros-cristianos-2017.jpg',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const Center(
                  child: Text('Promoción 1', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              height: 100,
              width: double.infinity,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade400, width: 1.5),
              ),
              child: Image.network(
                'https://raw.githubusercontent.com/Jorge-Dominguez-0486/imagenes-para-flutter-6J-11-02-2026/main/libreria31.png',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const Center(
                  child: Text('Promoción 2', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
                ),
              ),
            ),
          ],
        ),
      ),
      
      // Barra de navegación inferior
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey[600],
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == 1) {
            Navigator.pushNamed(context, '/pantalla3');
          } else if (index == 0) {
            Navigator.pop(context); // Regresa a la pantalla de Inicio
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