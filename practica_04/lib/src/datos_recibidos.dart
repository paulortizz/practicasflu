import 'package:flutter/material.dart';
import 'package:practica_04/src/home_page.dart';

class DatosPage extends StatelessWidget {
  final Data datos;
  const DatosPage({super.key, required this.datos});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Datos Recibidos'), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Los datos son:'),

            Text('Nombre: ${datos.nombre}'),
            Text('Sexo: ${datos.sexo}'),
          ],
        ),
      ),
    );
  }
}
