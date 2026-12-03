import 'package:flutter/material.dart';
import 'package:projectdammobile/services/bloqueo_services.dart';
import 'package:projectdammobile/services/calendario_escolar_datos.dart';
import 'package:projectdammobile/services/tema.dart';
import 'package:projectdammobile/widgets/barra_navegacion.dart';

class SeleccionarDiasPages extends StatefulWidget {
  const SeleccionarDiasPages({super.key});

  @override
  State<SeleccionarDiasPages> createState() => _SeleccionarDiasPagesState();
}

class _SeleccionarDiasPagesState extends State<SeleccionarDiasPages> {
  static const _meses = [
    'Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio',
    'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre',
  ];
  static const _diasSemana = ['L', 'M', 'X', 'J', 'V', 'S', 'D'];
  static const _morado = Color.fromARGB(255, 120, 77, 194);

  late final DateTime _hoy;
  late DateTime _mesVisible;
  final Set<DateTime> _seleccionados = {};
  final Set<DateTime> _bloqueados = {};
  final Map<DateTime, Color> _festivos = CalendarioEscolarDatos.diasFestivos;
  bool _cargandoBloqueos = true;
  String? _errorBloqueos;

  @override
  void initState() {
    super.initState();
    final ahora = DateTime.now();
    _hoy = DateTime(ahora.year, ahora.month, ahora.day);
    _mesVisible = DateTime(_hoy.year, _hoy.month);
    _cargarBloqueos();
  }

  Future<void> _cargarBloqueos() async {
    setState(() {
      _cargandoBloqueos = true;
      _errorBloqueos = null;
    });
    try {
      final dias = await BloqueoService().diasBloqueados();
      if (!mounted) return;
      setState(() {
        _bloqueados
          ..clear()
          ..addAll(dias);
        _seleccionados.removeWhere(_bloqueados.contains);
        _cargandoBloqueos = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorBloqueos = 'No se pudieron cargar los días bloqueados';
        _cargandoBloqueos = false;
      });
    }
  }

  bool get _puedeIrAtras => _mesVisible.isAfter(DateTime(_hoy.year, _hoy.month));

  void _cambiarMes(int delta) {
    setState(() {
      _mesVisible = DateTime(_mesVisible.year, _mesVisible.month + delta);
    });
  }

  void _alternarDia(DateTime dia) {
    setState(() {
      if (!_seleccionados.remove(dia)) {
        _seleccionados.add(dia);
      }
    });
  }

  String _formato(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

  void _confirmar() {
    final dias = _seleccionados.toList()..sort();
    debugPrint('Días confirmados: $dias');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${dias.length} día(s) confirmados')),
    );
  }

  Widget _celdaDia(int numero) {
    final dia = DateTime(_mesVisible.year, _mesVisible.month, numero);
    final pasado = dia.isBefore(_hoy);
    final seleccionado = _seleccionados.contains(dia);
    final bloqueado = _bloqueados.contains(dia);
    final festivo = _festivos[dia];
    final finDeSemana =
        dia.weekday == DateTime.saturday || dia.weekday == DateTime.sunday;
    final esHoy = dia == _hoy;
    final noSeleccionable = pasado || bloqueado || finDeSemana || festivo != null;

    Color colorFondo = Colors.transparent;
    Color colorTexto = context.texto;

    if (bloqueado) {
      colorFondo = Colors.red;
      colorTexto = Colors.white;
    } else if (festivo != null) {
      colorFondo = festivo;
      colorTexto = festivo.computeLuminance() > 0.5 ? Colors.black87 : Colors.white;
    } else if (finDeSemana) {
      colorFondo = Colors.grey.withValues(alpha: .35);
      colorTexto = Colors.grey;
    } else if (seleccionado) {
      colorFondo = _morado;
      colorTexto = Colors.white;
    } else if (pasado) {
      colorTexto = context.texto.withValues(alpha: .25);
    }

    return GestureDetector(
      onTap: noSeleccionable ? null : () => _alternarDia(dia),
      child: Container(
        margin: const EdgeInsets.all(3),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: colorFondo,
          shape: BoxShape.circle,
          border: esHoy ? Border.all(color: Colors.amber, width: 2) : null,
        ),
        child: Text(
          '$numero',
          style: TextStyle(
            color: colorTexto,
            fontWeight: seleccionado ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _puntoLeyenda(Color color, String texto) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(
          texto,
          style: TextStyle(color: context.textoSuave, fontSize: 12),
        ),
      ],
    );
  }

  Widget _estadoBloqueos() {
    if (_cargandoBloqueos) {
      return Text(
        'Cargando días bloqueados...',
        style: TextStyle(color: context.textoSuave, fontSize: 12),
      );
    }
    if (_errorBloqueos != null) {
      return Row(
        children: [
          Expanded(
            child: Text(
              _errorBloqueos!,
              style: const TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),
          TextButton(
            onPressed: _cargarBloqueos,
            child: const Text('Reintentar'),
          ),
        ],
      );
    }
    return Wrap(
      spacing: 16,
      runSpacing: 4,
      children: [
        _puntoLeyenda(Colors.red, 'Día bloqueado'),
        _puntoLeyenda(Colors.grey, 'Fin de semana'),
        _puntoLeyenda(CalendarioEscolarDatos.cVacances, 'Vacaciones y festivos'),
        _puntoLeyenda(CalendarioEscolarDatos.cLocals, 'Festivo local'),
      ],
    );
  }

  Widget _calendario() {
    final primerDia = DateTime(_mesVisible.year, _mesVisible.month, 1);
    final huecos = primerDia.weekday - 1;
    final diasMes = DateTime(_mesVisible.year, _mesVisible.month + 1, 0).day;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.texto.withValues(alpha: .05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.deepPurple, width: 2),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: _puedeIrAtras ? () => _cambiarMes(-1) : null,
                icon: const Icon(Icons.chevron_left),
                color: context.texto,
                disabledColor: context.texto.withValues(alpha: .25),
              ),
              Text(
                '${_meses[_mesVisible.month - 1]} ${_mesVisible.year}',
                style: TextStyle(
                  color: context.texto,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: () => _cambiarMes(1),
                icon: const Icon(Icons.chevron_right),
                color: context.texto,
              ),
            ],
          ),
          GridView.count(
            crossAxisCount: 7,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              for (final d in _diasSemana)
                Center(
                  child: Text(
                    d,
                    style: TextStyle(
                      color: context.textoSuave,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              for (var i = 0; i < huecos; i++) const SizedBox.shrink(),
              for (var n = 1; n <= diasMes; n++) _celdaDia(n),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ordenados = _seleccionados.toList()..sort();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: context.texto),
        title: Text(
          'SELECCIONAR DÍAS',
          style: TextStyle(color: context.texto, fontSize: 18),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _calendario(),
                      const SizedBox(height: 8),
                      _estadoBloqueos(),
                      const SizedBox(height: 12),
                      Text(
                        'Días seleccionados (${ordenados.length})',
                        style: TextStyle(
                          color: context.texto,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      if (ordenados.isEmpty)
                        Text(
                          'Toca un día del calendario para seleccionarlo',
                          style: TextStyle(color: context.textoSuave),
                        )
                      else
                        Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          children: [
                            for (final d in ordenados)
                              Chip(
                                label: Text(_formato(d)),
                                labelStyle: const TextStyle(color: Colors.white),
                                backgroundColor: _morado,
                                deleteIconColor: Colors.white,
                                onDeleted: () => _alternarDia(d),
                              ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: FilledButton(
                  onPressed: ordenados.isEmpty ? null : _confirmar,
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('CONFIRMAR SELECCIÓN'),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const BarraNavegacion(actual: Seccion.inicio),
    );
  }
}