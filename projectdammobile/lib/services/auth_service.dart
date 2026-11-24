import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  static const String baseUrl = 'http://localhost:8080/api';

  Future<Map<String, dynamic>> login(String codigo, String password) async{
    final respuesta = await http
    .post(
      Uri.parse('$baseUrl/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'codigo': codigo, 'password': password}),
    )
    .timeout(const Duration(seconds: 10));

    if(respuesta.statusCode == 200){
      return jsonDecode(utf8.decode(respuesta.bodyBytes));
    }else if(respuesta.statusCode == 401){
      throw Exception('Codigo o contraseña incorectos');
    }else{
      throw Exception('Error del servidor (${respuesta.statusCode})');
    }
  }
}

