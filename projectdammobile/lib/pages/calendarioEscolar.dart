import 'package:flutter/material.dart';
import 'package:projectdammobile/services/tema.dart';
import 'package:projectdammobile/pages/login_pages.dart';
import 'package:flutter_calenders/flutter_calenders.dart';
import 'package:projectdammobile/services/sesion.dart';
import 'package:projectdammobile/widgets/barra_navegacion.dart';

class CalendarioEscolar extends StatefulWidget {
  const CalendarioEscolar({super.key});

  @override
  State<CalendarioEscolar> createState() => _CalendarioEscolarState();
}

class _CalendarioEscolarState extends State<CalendarioEscolar> {
  final String nombreUsuario = 'Pepe Reina';

  // ---------- COLORES DE LA LEYENDA ----------
  static const _cVacances = Colors.deepPurple;
  static const _cLocals = Colors.amber;
  static const _cIniciFi = Colors.lightGreenAccent;
  static const _cPaelles = Colors.orange;
  static const _cMercat = Colors.green;
  static const _cEvalEso = Colors.redAccent;
  static const _cEval2Bat = Colors.purpleAccent;
  static const _cNoLectius = Colors.grey;

  // Genera todos los días entre dos fechas (ambas incluidas)
  List<DateTime> _rango(DateTime inicio, DateTime fin) {
    final dias = <DateTime>[];
    for (var d = inicio;
        !d.isAfter(fin);
        d = DateTime(d.year, d.month, d.day + 1)) {
      dias.add(d);
    }
    return dias;
  }

  // ---------- EVENTOS DEL CALENDARIO ESCOLAR 2026-2027 ----------
  List<Event> get _eventos => [
        Event(
          eventName: 'Vacances i festius',
          color: _cVacances,
          dates: [
            DateTime(2026, 10, 9),
            DateTime(2026, 10, 12),
            DateTime(2026, 12, 8),
            ..._rango(DateTime(2026, 12, 21), DateTime(2026, 12, 31)),
            ..._rango(DateTime(2027, 1, 1), DateTime(2027, 1, 6)),
            DateTime(2027, 3, 19),
            ..._rango(DateTime(2027, 3, 25), DateTime(2027, 4, 5)),
          ],
        ),
        Event(
          eventName: 'Festius locals',
          color: _cLocals,
          dates: [
            DateTime(2026, 9, 29),
            DateTime(2026, 12, 7),
            DateTime(2027, 2, 19),
            DateTime(2027, 4, 30),
          ],
        ),
        Event(
          eventName: 'Inici i fi de curs',
          color: _cIniciFi,
          dates: [DateTime(2026, 9, 9), DateTime(2027, 6, 18)],
        ),
        Event(
          eventName: 'Paelles',
          color: _cPaelles,
          dates: [DateTime(2027, 3, 24)],
        ),
        Event(
          eventName: 'Mercat Solidari',
          color: _cMercat,
          dates: [DateTime(2027, 4, 29)],
        ),
        Event(
          eventName: 'Avaluacions ESO i 1BAT',
          color: _cEvalEso,
          dates: [
            ..._rango(DateTime(2026, 9, 21), DateTime(2026, 9, 24)),
            DateTime(2026, 9, 28),
            DateTime(2026, 9, 30),
            DateTime(2026, 12, 9),
            DateTime(2026, 12, 10),
            ..._rango(DateTime(2026, 12, 14), DateTime(2026, 12, 16)),
            ..._rango(DateTime(2027, 3, 15), DateTime(2027, 3, 17)),
            DateTime(2027, 3, 22),
            DateTime(2027, 3, 23),
            DateTime(2027, 6, 9),
            DateTime(2027, 6, 10),
            ..._rango(DateTime(2027, 6, 14), DateTime(2027, 6, 16)),
          ],
        ),
        Event(
          eventName: 'Avaluacions 2BAT',
          color: _cEval2Bat,
          dates: [
            DateTime(2026, 11, 24),
            DateTime(2027, 3, 4),
            DateTime(2027, 5, 18),
          ],
        ),
        Event(
          eventName: 'Laborables no lectius',
          color: _cNoLectius,
          dates: [
            ..._rango(DateTime(2026, 9, 1), DateTime(2026, 9, 4)),
            DateTime(2026, 9, 7),
            DateTime(2026, 9, 8),
            ..._rango(DateTime(2027, 6, 21), DateTime(2027, 6, 25)),
            ..._rango(DateTime(2027, 6, 28), DateTime(2027, 6, 30)),
            ..._rango(DateTime(2027, 7, 1), DateTime(2027, 7, 2)),
            ..._rango(DateTime(2027, 7, 5), DateTime(2027, 7, 9)),
            ..._rango(DateTime(2027, 7, 12), DateTime(2027, 7, 16)),
            ..._rango(DateTime(2027, 7, 19), DateTime(2027, 7, 23)),
            ..._rango(DateTime(2027, 7, 26), DateTime(2027, 7, 30)),
          ],
        ),
      ];

  // ---------- LEYENDA ----------
  Widget _itemLeyenda(Color color, String texto, {bool cuadrado = false}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            shape: cuadrado ? BoxShape.rectangle : BoxShape.circle,
            borderRadius: cuadrado ? BorderRadius.circular(3) : null,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          texto,
          style: TextStyle(color: context.texto, fontSize: 13),
        ),
      ],
    );
  }

  Widget _leyenda() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.texto.withValues(alpha: .05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.deepPurple, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _itemLeyenda(_cVacances, 'Vacances i festius'),
          const SizedBox(height: 8),
          _itemLeyenda(_cLocals, 'Festius locals'),
          const SizedBox(height: 8),
          _itemLeyenda(_cIniciFi, 'Inici i fi de curs'),
          const SizedBox(height: 8),
          _itemLeyenda(_cPaelles, 'Paelles'),
          const SizedBox(height: 8),
          _itemLeyenda(_cMercat, 'Mercat Solidari'),
          const SizedBox(height: 8),
          _itemLeyenda(_cEvalEso, 'Avaluacions ESO i 1BAT', cuadrado: true),
          const SizedBox(height: 8),
          _itemLeyenda(_cEval2Bat, 'Avaluacions 2BAT', cuadrado: true),
          const SizedBox(height: 8),
          _itemLeyenda(_cNoLectius, 'Laborables no lectius'),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          PopupMenuButton<String>(
            offset: const Offset(0, 48),
            color: context.panel,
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
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'Perfil',
                child: Row(
                  children: [
                    Icon(Icons.person_4, color: context.texto),
                    SizedBox(width: 12),
                    Text(
                      'Mi perfil',
                      style: TextStyle(color: context.texto),
                    ),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'Ajustes',
                child: Row(
                  children: [
                    Icon(Icons.settings, color: context.texto),
                    SizedBox(width: 12),
                    Text(
                      'Ajustes',
                      style: TextStyle(color: context.texto),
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
                    style: TextStyle(
                      color: context.texto,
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
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            children: [
              Text(
                'CALENDARI ESCOLAR 2026-2027',
                style: TextStyle(
                  color: context.texto,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'IES Marcos Zaragoza',
                style: TextStyle(color: context.textoSuave, fontSize: 14),
              ),
              const SizedBox(height: 16),
              EventBasedCalender(
                margin: const EdgeInsets.symmetric(horizontal: 10),
                padding: const EdgeInsets.all(10),
                events: _eventos,
                primaryColor: const Color.fromARGB(255, 120, 77, 194),
                backgroundColor: context.texto.withValues(alpha: .05),
                chooserColor: context.texto,
                startYear: 2026,
                endYear: 2027,
                currentMonthDateColor: context.texto,
                pastFutureMonthDateColor: context.texto.withValues(alpha: .25),
                isSelectedColor: Colors.amber,
                isSelectedShow: true,
                showEvent: false,
                onDateTap: (date) {
                  debugPrint(date.toString());
                },
              ),
              const SizedBox(height: 20),
              _leyenda(),
              const SizedBox(height: 16),
            ],
          ),
        ),
        
      ),
      bottomNavigationBar: const BarraNavegacion(actual: Seccion.inicio),
    );
  }
}