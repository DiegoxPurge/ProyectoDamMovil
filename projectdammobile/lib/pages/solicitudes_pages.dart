import 'package:flutter/material.dart';
import 'package:projectdammobile/services/tema.dart';
import 'package:projectdammobile/widgets/barra_navegacion.dart';

class SolicitudesPages extends StatelessWidget{
  const SolicitudesPages({super.key});

  @override 
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: context.texto),
        title: Text(
          'SOLICITUDES',
          style: TextStyle(color: context.textoSuave),
        ),
      ),
      bottomNavigationBar: const BarraNavegacion(actual: Seccion.solicitudes),
    );
  }
}