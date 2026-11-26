import 'package:flutter/material.dart';
import 'package:projectdammobile/pages/horarios_tab.dart';
import 'package:projectdammobile/widgets/barra_navegacion.dart';

class ClasesPages extends StatelessWidget{
  const ClasesPages({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: const Color.fromARGB(228, 0, 0, 0),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'MIS CLASES',
          style: TextStyle(color: Colors.white,fontSize: 18),
        ),
      ),
      body: const SafeArea(child: HorariosTab()),
      bottomNavigationBar: const BarraNavegacion(actual: Seccion.clases),
    );
  }
}