
import 'package:flutter/material.dart';
import 'package:projectdammobile/pages/login_pages.dart';


import 'package:flutter_calenders/flutter_calenders.dart';

class CalendarioEscolar extends StatefulWidget {
  const CalendarioEscolar({super.key});

  @override
  State<CalendarioEscolar> createState() => _CalendarioEscolarState();
}

class _CalendarioEscolarState extends State<CalendarioEscolar> {
  final String nombreUsuario = 'Pepe Reina';

  Widget _botonVisualizar(
    String texto,
    VoidCallback onPressed, {
    String? subtexto,
    IconData? icono,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 80,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: const Color.fromARGB(127, 104, 58, 183),
          foregroundColor: Colors.white,
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: const BorderSide(
              color: Colors.deepPurple,
              width: 2,
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            if (icono != null) ...[
              Icon(
                icono,
                size: 28,
                color: const Color.fromARGB(255, 120, 77, 194),
              ),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    texto,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (subtexto != null)
                    Text(
                      subtexto,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(228, 0, 0, 0),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          PopupMenuButton<String>(
            offset: const Offset(0, 48),
            color: const Color.fromARGB(255, 30, 30, 30),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            onSelected: (valor) {
              switch (valor) {
                case 'Perfil':
                  // Meter perfil
                  break;

                case 'Ajustes':
                  // Hacer ajustes
                  break;

                case 'Salir':
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const LoginPages(),
                    ),
                    (route) => false,
                  );
                  break;
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: 'Perfil',
                child: Row(
                  children: [
                    Icon(Icons.person_4, color: Colors.white),
                    SizedBox(width: 12),
                    Text(
                      'Mi perfil',
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'Ajustes',
                child: Row(
                  children: [
                    Icon(Icons.settings, color: Colors.white),
                    SizedBox(width: 12),
                    Text(
                      'Ajustes',
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'Salir',
                child: Row(
                  children: [
                    Icon(Icons.logout, color: Colors.redAccent),
                    SizedBox(width: 12),
                    Text(
                      'Cerrar sesión',
                      style: TextStyle(color: Colors.redAccent),
                    ),
                  ],
                ),
              ),
            ],
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  Text(
                    nombreUsuario,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.account_circle,
                    size: 32,
                    color: Color.fromARGB(255, 120, 77, 194),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
           body: SafeArea(
        child: Center(
          child: EventBasedCalender(
            margin: const EdgeInsets.symmetric(horizontal: 10),
            padding: const EdgeInsets.all(10),
            events: [
              Event(
                eventName: 'Examen',
                dates: [DateTime(2026, 11, 12), DateTime(2026, 11, 13)],
                color: Colors.green,
              ),
              Event(
                eventName: 'Festivo',
                dates: [DateTime(2026, 11, 20)],
                color: Colors.orange,
              ),
            ],
            primaryColor: const Color.fromARGB(255, 120, 77, 194),
            backgroundColor: Colors.white.withValues(alpha: .05),
            chooserColor: Colors.white,
            endYear: 2028,
            startYear: 2020,
            currentMonthDateColor: Colors.white,
            pastFutureMonthDateColor: Colors.white24,
            isSelectedColor: Colors.amber,
            isSelectedShow: true,
            showEvent: true,
            onDateTap: (date) {
              print(date);
            },
          ),
        ),
      ),
    );
    
  }
}
