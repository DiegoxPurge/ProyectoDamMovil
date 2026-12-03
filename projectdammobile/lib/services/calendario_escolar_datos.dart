import 'package:flutter/material.dart';

class CalendarioEscolarDatos {
  static const Color cVacances = Colors.deepPurple;
  static const Color cLocals = Colors.amber;

  static List<DateTime> rango(DateTime inicio, DateTime fin) {
    final dias = <DateTime>[];
    for (var d = inicio;
        !d.isAfter(fin);
        d = DateTime(d.year, d.month, d.day + 1)) {
      dias.add(d);
    }
    return dias;
  }

  static List<DateTime> get vacancesYFestius => [
        DateTime(2026, 10, 9),
        DateTime(2026, 10, 12),
        DateTime(2026, 12, 8),
        ...rango(DateTime(2026, 12, 21), DateTime(2026, 12, 31)),
        ...rango(DateTime(2027, 1, 1), DateTime(2027, 1, 6)),
        DateTime(2027, 3, 19),
        ...rango(DateTime(2027, 3, 25), DateTime(2027, 4, 5)),
      ];

  static List<DateTime> get festiusLocals => [
        DateTime(2026, 9, 29),
        DateTime(2026, 12, 7),
        DateTime(2027, 2, 19),
        DateTime(2027, 4, 30),
      ];

  static Map<DateTime, Color> get diasFestivos {
    final mapa = <DateTime, Color>{};
    for (final d in vacancesYFestius) {
      mapa[d] = cVacances;
    }
    for (final d in festiusLocals) {
      mapa[d] = cLocals;
    }
    return mapa;
  }
}