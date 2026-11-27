import 'package:flutter/material.dart';

class Tema {
  static final ValueNotifier<ThemeMode> modo = ValueNotifier(ThemeMode.dark);

  static void alternar() {
    modo.value =
        modo.value == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
  }
}

extension ColoresApp on BuildContext {
  bool get esOscuro => Theme.of(this).brightness == Brightness.dark;

  Color get fondo => esOscuro ? const Color(0xE4000000) : const Color(0xFFFFFFFF);
  Color get texto => esOscuro ? const Color(0xFFFFFFFF) : const Color(0xDD000000);
  Color get textoSuave =>
      esOscuro ? const Color(0xB3FFFFFF) : const Color(0x99000000);
  Color get panel =>
      esOscuro ? const Color(0xFF1E1E1E) : const Color(0xFFFFFFFF);
}