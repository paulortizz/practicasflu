import 'package:flutter/material.dart';

class ResultadosPage extends StatelessWidget {
  final double imc;
  final String clasificacion;
  final String imagenPath;

  const ResultadosPage({
    super.key,
    required this.imc,
    required this.clasificacion,
    required this.imagenPath,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Resultado del IMC'), centerTitle: true), 
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Tu IMC es:', style: TextStyle(fontSize: 20)),
            Text(
              imc.toStringAsFixed(2),
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text(
              clasificacion,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            if (imagenPath.isNotEmpty) Image.asset(imagenPath, height: 200),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Volver a calcular'),
            ),
          ],
        ),
      ),
    );
  }
}
