import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPage extends StatefulWidget {
  @override
  _SharedPageState createState() => _SharedPageState();
}

class _SharedPageState extends State<SharedPage> {
  int _edad = 0;
  String _nombre = '';

  _grabarDatos() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    prefs.setInt('edad', 23);
    prefs.setString('nombre', 'Ilan Cisneros');
  }

  leerDatos() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    _edad = prefs.getInt('edad') ?? 0;
    _nombre = prefs.getString('nombre') ?? '';

    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    leerDatos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Practica 11'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Nombre: $_nombre', style: TextStyle(fontSize: 30.0)),
            Text('Edad: $_edad', style: TextStyle(fontSize: 30.0)),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          _grabarDatos();
          leerDatos();
        },
      ),
    );
  }
}
