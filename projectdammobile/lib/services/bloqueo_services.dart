import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:projectdammobile/services/auth_service.dart';

class BloqueoService {
  Future<Set<DateTime>> diasBloqueados() async {
    final respuesta = await http
        .get(Uri.parse('${AuthService.baseUrl}/bloqueos'))
        .timeout(const Duration(seconds: 10));

    if (respuesta.statusCode != 200) {
      throw Exception('Error del servidor (${respuesta.statusCode})');
    }

    final lista = jsonDecode(utf8.decode(respuesta.bodyBytes)) as List;
    final dias = <DateTime>{};

    for (final item in lista) {
      final inicio = DateTime.parse('${item['fechaInicio']}');
      final fin = DateTime.parse('${item['fechaFin']}');
      var dia = DateTime(inicio.year, inicio.month, inicio.day);
      final ultimo = DateTime(fin.year, fin.month, fin.day);

      while (!dia.isAfter(ultimo)) {
        dias.add(dia);
        dia = DateTime(dia.year, dia.month, dia.day + 1);
      }
    }
    return dias;
  }
}