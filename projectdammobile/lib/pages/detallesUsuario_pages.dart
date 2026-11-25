import 'package:flutter/material.dart';
import 'package:projectdammobile/pages/login_pages.dart';
import 'package:projectdammobile/services/sesion.dart';
import 'package:projectdammobile/services/sesion.dart';

class DetallesusuarioPages extends StatefulWidget {
  const DetallesusuarioPages({super.key});

  @override
  State<DetallesusuarioPages> createState() => _DetallesUsuarioState();
}

class _DetallesUsuarioState extends State<DetallesusuarioPages> {
  String get nombreUsuario => Sesion.nombreCompleto;

  String _dato(String clave) => '${Sesion.profesor?[clave] ?? ''}';

  Widget _inputUsuario({
    required String label,
    required String valor, // texto que aparece ya escrito
    IconData? icono,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: TextFormField(
        initialValue: valor,
        textCapitalization: TextCapitalization.sentences,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white70),
          prefixIcon: icono != null
              ? Icon(icono, color: const Color.fromARGB(255, 120, 77, 194))
              : null,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: const BorderSide(color: Colors.deepPurple, width: 2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: const BorderSide(
              color: Color.fromARGB(255, 120, 77, 194),
              width: 2,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(228, 0, 0, 0),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white), // flecha de volver
        actions: [
          PopupMenuButton<String>(
            offset: const Offset(0, 48), // El menú
            color: const Color.fromARGB(255, 30, 30, 30),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            onSelected: (valor) {
              switch (valor) {
                case 'Ajustes':
                  // hacer ajustes
                  break;
                case 'Salir':
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginPages()),
                    (route) => false,
                  ); // Vuelve al login
                  break;
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: 'Ajustes',
                child: Row(
                  children: [
                    Icon(Icons.settings, color: Colors.white70),
                    SizedBox(width: 12),
                    Text('Ajustes', style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'Salir',
                child: Row(
                  children: [
                    Icon(Icons.logout, color: Colors.redAccent),
                    SizedBox(width: 12),
                    Text(
                      'Cerrar sesión',
                      style: TextStyle(color: Colors.redAccent),
                    ),
                  ],
                ),
              ),
            ],
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  Text(
                    nombreUsuario,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.account_circle,
                    size: 32,
                    color: Color.fromARGB(255, 120, 77, 194),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        // El scroll va por fuera para poder deslizar hacia abajo
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 16),
                const CircleAvatar(
                  radius: 60,
                  backgroundColor: Color.fromARGB(255, 120, 77, 194),
                  child: CircleAvatar(
                    radius: 57,
                    backgroundImage: AssetImage('assets/images/profesor1.png'),
                  ),
                ),
                const SizedBox(height: 32),
                _inputUsuario(label: 'Nombre', valor: _dato('nombre'), icono: Icons.account_circle),
                _inputUsuario(label: 'Apellidos', valor: _dato('apellidos'), icono: Icons.badge),
                _inputUsuario(label: 'Dni', valor: _dato('dni'), icono: Icons.account_balance),
                _inputUsuario(label: 'CP', valor: _dato('cp'), icono: Icons.account_balance_sharp),
                _inputUsuario(label: 'Localidad', valor: _dato('localidad'), icono: Icons.add_business),
                _inputUsuario(label: 'Telefono', valor: _dato('telefono'), icono: Icons.airport_shuttle_outlined),
                _inputUsuario(label: 'Direccion', valor: _dato('direccion'), icono: Icons.accessibility_new_outlined),
                _inputUsuario(label: 'Cuerpo', valor: _dato('cuerpo'), icono: Icons.badge),
                _inputUsuario(label: 'Especialidad', valor: _dato('especialidad'), icono: Icons.account_balance),
                _inputUsuario(label: 'Departamento', valor: _dato('departamento'), icono: Icons.add_alert),
              ],
            ),
          ),
        ),
      ),
    );
  }
}