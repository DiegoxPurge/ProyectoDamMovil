import 'package:flutter/material.dart';
import 'package:projectdammobile/services/tema.dart';
import 'package:projectdammobile/services/horario_service.dart';
import 'package:projectdammobile/services/sesion.dart';

class HorariosTab extends StatefulWidget {
  const HorariosTab({super.key});

  @override
  State<HorariosTab> createState() => _HorariosTabState();
}

class _HorariosTabState extends State<HorariosTab> {
  static const _dias = ['MONDAY', 'TUESDAY', 'WEDNESDAY', 'THURSDAY', 'FRIDAY'];
  static const _nombresDia = ['Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes'];
  static const _letras = ['L', 'M', 'X', 'J', 'V'];
  static const _meses = [
    'enero', 'febrero', 'marzo', 'abril', 'mayo', 'junio',
    'julio', 'agosto', 'septiembre', 'octubre', 'noviembre', 'diciembre',
  ];
  static const _colores = [
    Color(0xFFE8445A), // rojo
    Color(0xFFFF8A2B), // naranja
    Color(0xFFFFF59D), // amarillo
    Color(0xFF1DB56B), // verde
    Color(0xFF2E9BDA), // azul claro
    Color(0xFF3F5FD0), // azul
    Color(0xFFB04BC9), // morado
    Color(0xFF7D8FA3), // gris
  ];
  static const _morado = Color.fromARGB(255, 120, 77, 194);

  late Future<List<Map<String, dynamic>>> _futuro;
  late int _dia;

  @override
  void initState() {
    super.initState();
    final hoy = DateTime.now().weekday; // lunes = 1 ... domingo = 7
    _dia = hoy <= 5 ? hoy - 1 : 0;      // fin de semana -> lunes
    _futuro = _pedir();
  }

  Future<List<Map<String, dynamic>>> _pedir() {
    final dni = '${Sesion.profesor?['dni'] ?? ''}';
    return HorarioService().sesionesDelProfesor(dni);
  }

  Future<void> _recargar() async {
    setState(() {
      _futuro = _pedir();
    });
    try {
      await _futuro;
    } catch (_) {}
  }

  String _fechaDelDia(int dia) {
    final ahora = DateTime.now();
    final lunes = ahora.subtract(Duration(days: ahora.weekday - 1));
    final fecha = lunes.add(Duration(days: dia));
    return '${fecha.day} de ${_meses[fecha.month - 1]}';
  }

  String _hora(dynamic valor) {
    final texto = '$valor';
    return texto.length >= 5 ? texto.substring(0, 5) : texto;
  }

  Color _colorDe(String codGrupo) {
    final suma = codGrupo.codeUnits.fold<int>(0, (a, b) => a + b);
    return _colores[suma % _colores.length];
  }

  Widget _selectorDias() {
    return Row(
      children: [
        for (var i = 0; i < _dias.length; i++)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: GestureDetector(
                onTap: () => setState(() => _dia = i),
                child: Container(
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: _dia == i ? _morado : context.texto.withValues(alpha: .08),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    _letras[i],
                    style: TextStyle(
                      color: _dia == i ? Colors.white : context.texto,
                      fontWeight: _dia == i ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _tarjeta(int numero, Map<String, dynamic> sesion) {
    final grupo = sesion['grupo'] as Map<String, dynamic>?;
    final profesor = sesion['profesor'] as Map<String, dynamic>?;
    final codGrupo = '${grupo?['codGrupo'] ?? '-'}';
    final nombre = '${profesor?['nombre'] ?? ''} ${profesor?['apellidos'] ?? ''}'.trim();

    final fondo = _colorDe(codGrupo);
    final textoColor = fondo.computeLuminance() > 0.6 ? Colors.black87 : Colors.white;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: fondo,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 24,
            child: Text('$numero', style: TextStyle(color: textoColor, fontSize: 16)),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(_hora(sesion['horaInicio']), style: TextStyle(color: textoColor)),
              Text(_hora(sesion['horaFin']), style: TextStyle(color: textoColor)),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  codGrupo,
                  style: TextStyle(
                    color: textoColor,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(nombre, style: TextStyle(color: textoColor)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: _futuro,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'No se pudo cargar el horario',
                  style: TextStyle(color: context.texto),
                ),
                const SizedBox(height: 12),
                FilledButton(onPressed: _recargar, child: const Text('Reintentar')),
              ],
            ),
          );
        }

        final delDia = (snapshot.data ?? [])
            .where((s) => s['diaSemana'] == _dias[_dia])
            .toList()
          ..sort((a, b) => '${a['horaInicio']}'.compareTo('${b['horaInicio']}'));

        return RefreshIndicator(
          onRefresh: _recargar,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _nombresDia[_dia],
                    style: TextStyle(
                      color: context.texto,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    _fechaDelDia(_dia),
                    style: const TextStyle(color: Color(0xFF2E9BDA), fontSize: 16),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _selectorDias(),
              const SizedBox(height: 16),
              if (delDia.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 40),
                  child: Center(
                    child: Text(
                      'No tienes clases este día',
                      style: TextStyle(color: context.textoSuave),
                    ),
                  ),
                )
              else
                for (var i = 0; i < delDia.length; i++) _tarjeta(i + 1, delDia[i]),
            ],
          ),
        );
      },
    );
  }
}