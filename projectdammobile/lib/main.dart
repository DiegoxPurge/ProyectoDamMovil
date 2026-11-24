import 'package:flutter/material.dart';
import 'package:projectdammobile/pages/calendarioEscolar.dart';
import 'package:projectdammobile/pages/detallesUsuario_pages.dart';
import 'package:projectdammobile/pages/home_pages.dart';
import 'package:projectdammobile/pages/splash_screen.dart';
import 'package:projectdammobile/pages/login_pages.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mi App',
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: const DetallesusuarioPages(),
    );
  }
}  