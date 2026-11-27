import 'package:flutter/material.dart';
import 'package:projectdammobile/services/tema.dart';
import 'package:projectdammobile/pages/horarios_tab.dart';
import 'package:projectdammobile/widgets/barra_navegacion.dart';

class ClasesPages extends StatelessWidget{
  const ClasesPages({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: context.texto),
        title: Text(
          'MIS CLASES',
          style: TextStyle(color: context.texto, fontSize: 18),
        ),
      ),
      body: const SafeArea(child: HorariosTab()),
      bottomNavigationBar: const BarraNavegacion(actual: Seccion.clases),
    );
  }
}