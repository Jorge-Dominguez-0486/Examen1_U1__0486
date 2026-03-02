import 'package:flutter/material.dart';
// Importamos los archivos desde tu nueva carpeta 'mispantallas'
import 'mispantallas/inicio.dart';
import 'mispantallas/pantalla2.dart';
import 'mispantallas/pantalla3.dart';

void main() {
  runApp(const MiLibreriaApp());
}

class MiLibreriaApp extends StatelessWidget {
  const MiLibreriaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Librería Cristiana',
      theme: ThemeData(
        primaryColor: Colors.indigo,
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.indigo)
            .copyWith(secondary: Colors.amber),
        scaffoldBackgroundColor: Colors.grey[50],
      ),
      initialRoute: '/',
      // Rutas nombradas declaradas exclusivamente aquí
      routes: {
        '/': (context) => const Inicio(),
        '/pantalla2': (context) => const Pantalla2(),
        '/pantalla3': (context) => const Pantalla3(),
      },
    );
  }
}