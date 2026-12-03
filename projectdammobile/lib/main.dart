import 'package:flutter/material.dart';
import 'package:projectdammobile/pages/detallesUsuario_pages.dart';
import 'package:projectdammobile/pages/home_pages.dart';
import 'package:projectdammobile/pages/login_pages.dart';
import 'package:projectdammobile/pages/splash_screen.dart';
import 'package:projectdammobile/services/tema.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: Tema.modo,
      builder: (context, modo, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Mi App',
          themeMode: modo,
          theme: ThemeData(
            colorSchemeSeed: Colors.blue,
            useMaterial3: true,
            brightness: Brightness.light,
            scaffoldBackgroundColor: Colors.white,
          ),
          darkTheme: ThemeData(
            colorSchemeSeed: Colors.blue,
            useMaterial3: true,
            brightness: Brightness.dark,
            scaffoldBackgroundColor: const Color(0xE4000000),
          ),
          home: const LoginPages()
        );
      },
    );
  }
}