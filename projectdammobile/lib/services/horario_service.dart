import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:projectdammobile/services/auth_service.dart';

class HorarioService {
  Future<List<Map<String, dynamic>>> sesionesDelProfesor(String dni) async {
    final respuesta = await http
        .get(Uri.parse('${AuthService.baseUrl}/sesiones/profesor/$dni'))
        .timeout(const Duration(seconds: 10));

    if (respuesta.statusCode == 200) {
      final lista = jsonDecode(utf8.decode(respuesta.bodyBytes)) as List;
      return lista.map((e) => e as Map<String, dynamic>).toList();
    }
    throw Exception('Error del servidor (${respuesta.statusCode})');
  }
}