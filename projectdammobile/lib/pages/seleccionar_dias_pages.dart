import 'package:flutter/material.dart';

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

  @override
  void initState() {
    super.initState();
    final ahora = DateTime.now();
    _hoy = DateTime(ahora.year, ahora.month, ahora.day);
    _mesVisible = DateTime(_hoy.year, _hoy.month);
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
    final esHoy = dia == _hoy;

    return GestureDetector(
      onTap: pasado ? null : () => _alternarDia(dia),
      child: Container(
        margin: const EdgeInsets.all(3),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: seleccionado ? _morado : Colors.transparent,
          shape: BoxShape.circle,
          border: esHoy ? Border.all(color: Colors.amber, width: 2) : null,
        ),
        child: Text(
          '$numero',
          style: TextStyle(
            color: pasado ? Colors.white24 : Colors.white,
            fontWeight: seleccionado ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _calendario() {
    final primerDia = DateTime(_mesVisible.year, _mesVisible.month, 1);
    final huecos = primerDia.weekday - 1; // lunes = 1
    final diasMes = DateTime(_mesVisible.year, _mesVisible.month + 1, 0).day;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: .05),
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
                color: Colors.white,
                disabledColor: Colors.white24,
              ),
              Text(
                '${_meses[_mesVisible.month - 1]} ${_mesVisible.year}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: () => _cambiarMes(1),
                icon: const Icon(Icons.chevron_right),
                color: Colors.white,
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
                    style: const TextStyle(
                      color: Colors.white70,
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
      backgroundColor: const Color.fromARGB(228, 0, 0, 0),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'SELECCIONAR DÍAS',
          style: TextStyle(color: Colors.white, fontSize: 18),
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
                      const SizedBox(height: 20),
                      Text(
                        'Días seleccionados (${ordenados.length})',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      if (ordenados.isEmpty)
                        const Text(
                          'Toca un día del calendario para seleccionarlo',
                          style: TextStyle(color: Colors.white54),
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
    );
  }
}