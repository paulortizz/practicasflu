import 'package:flutter/material.dart';
import 'package:miniproyecto_imc/src/resultados_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final pesoCtrl = TextEditingController();
  final estaturaCtrl = TextEditingController();

  String clasificacion = '';
  String imagenPath = '';
  double imc = 0.0;

  void _calcularIMC() {
    double peso = double.tryParse(pesoCtrl.text) ?? 0.0;
    double estatura = double.tryParse(estaturaCtrl.text) ?? 0.0;

    if (peso > 0 && estatura > 0) {
      imc = peso / (estatura * estatura); // fomula del IMC
      _determinarClasificacion(); 
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => ResultadosPage(
            imc: imc,
            clasificacion: clasificacion,
            imagenPath: imagenPath,
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, ingresa valores validos.')),
      );
    }
  }

  void _determinarClasificacion() {
    if (imc < 18) {
      clasificacion = 'Peso Bajo. Necesario valorar signos de desnutricion';
      imagenPath = 'assets/bajo.png';
    } else if (imc >= 18 && imc <= 24.9) {
      clasificacion = 'Normal';
      imagenPath = 'assets/normal.png';
    } else if (imc >= 25 && imc <= 26.9) {
      clasificacion = 'Obesidad';
      imagenPath = 'assets/obesidad.png';
    } else if (imc >= 27 && imc <= 29.9) {
      clasificacion =
          'Obesidad grado I. Riesgo relativo para desarrollar enfermedades cardiovasculares.';
      imagenPath = 'assets/obesidad1.png';
    } else if (imc >= 30 && imc <= 39.9) {
      clasificacion =
          'Obesidad grado II. Riesgo relativo muy alto para el desarrollo de enfermedades cardiovasculares.';
      imagenPath = 'assets/obesidad2.png';
    } else {
      clasificacion =
          'Obesidad grado III. (Extrema o mórbida). Riesgo relativo extremadamente alto para el desarrollo de enfermedades cardiovasculares.';
      imagenPath = 'assets/obesidad3.png';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora de IMC'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: pesoCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Peso (en Kilogramos)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: estaturaCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Estatura (en Metros)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _calcularIMC,
              child: const Text('Calcular IMC'),
            ),
          ],
        ),
      ),
    );
  }
}
