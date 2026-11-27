import 'package:flutter/material.dart';
import 'package:projectdammobile/pages/home_pages.dart';
import 'package:projectdammobile/pages/clases_pages.dart';
import 'package:projectdammobile/pages/solicitudes_pages.dart';
import 'package:projectdammobile/services/tema.dart';

enum Seccion { inicio, clases, solicitudes }

class BarraNavegacion extends StatelessWidget {
  final Seccion actual;

  const BarraNavegacion({super.key, required this.actual});

  BottomNavigationBarItem _item(Seccion s) {
    switch (s) {
      case Seccion.inicio:
        return const BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Inicio',
        );
      case Seccion.clases:
        return const BottomNavigationBarItem(
          icon: Icon(Icons.calendar_view_day),
          label: 'Clases',
        );
      case Seccion.solicitudes:
        return const BottomNavigationBarItem(
          icon: Icon(Icons.description),
          label: 'Solicitudes',
        );
    }
  }

  void _ir(BuildContext context, Seccion destino) {
    if (destino == Seccion.inicio) {
      if (actual == Seccion.inicio && !Navigator.canPop(context)) return;
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const HomePages()),
        (route) => false,
      );
      return;
    }

    if (destino == actual) return;

    final Widget pagina = destino == Seccion.clases
        ? const ClasesPages()
        : const SolicitudesPages();
    final ruta = MaterialPageRoute<void>(builder: (_) => pagina);

    if (actual == Seccion.inicio) {
      Navigator.push(context, ruta);
    } else {
      Navigator.pushReplacement(context, ruta);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      backgroundColor: context.panel,
      selectedItemColor: const Color.fromARGB(255, 160, 120, 230),
      unselectedItemColor: context.textoSuave,
      currentIndex: Seccion.values.indexOf(actual),
      onTap: (i) => _ir(context, Seccion.values[i]),
      items: [for (final s in Seccion.values) _item(s)],
    );
  }
}