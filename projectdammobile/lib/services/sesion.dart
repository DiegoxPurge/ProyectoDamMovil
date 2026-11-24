class Sesion {
  static Map<String, dynamic>? profesor;

  static String get nombreCompleto {
    final p = profesor;
    if (p == null) return '';
    return '${p['nombre']} ${p['apellidos']}'.trim();
  }

  static void cerrar() {
    profesor = null;
  }
}