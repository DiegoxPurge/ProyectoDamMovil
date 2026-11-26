import 'package:flutter/material.dart';
import 'package:projectdammobile/widgets/barra_navegacion.dart';

class SolicitudesPages extends StatelessWidget{
  const SolicitudesPages({super.key});

  @override 
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(228, 0, 0, 0),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'SOLICITUDES',
          style: TextStyle(color: Colors.white54),
        ),
      ),
      bottomNavigationBar: const BarraNavegacion(actual: Seccion.solicitudes),
    );
  }
}