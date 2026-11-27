import 'package:flutter/material.dart';
import 'package:projectdammobile/pages/calendarioEscolar.dart';
import 'package:projectdammobile/pages/login_pages.dart';
import 'package:projectdammobile/pages/detallesUsuario_pages.dart';
import 'package:projectdammobile/services/sesion.dart';
import 'package:projectdammobile/pages/seleccionar_dias_pages.dart';
import 'package:projectdammobile/pages/solicitudes_pages.dart';
import 'package:projectdammobile/widgets/barra_navegacion.dart';
import 'package:projectdammobile/services/tema.dart';

class HomePages extends StatefulWidget {
  const HomePages({super.key});

  @override
  State<HomePages> createState() => _HomePagesState();
}

class _HomePagesState extends State<HomePages> {

String get nombreUsuario => Sesion.nombreCompleto;


  Widget _botonVisualizar(
    String texto,
    VoidCallback onPressed, {
    String? subtexto,
    IconData? icono,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 80,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: const Color.fromARGB(127, 104, 58, 183),
          foregroundColor: context.texto,
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 16),

          //Esta parte para el borde de los botones
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            //Colores a los bordes y ancho de borde
            side: BorderSide(color: Colors.deepPurple, width: 2),
          )
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            if (icono != null) ...[
              Icon(icono, size: 28, color: const Color.fromARGB(255, 120, 77, 194),),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    texto,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (subtexto != null)
                    Text(
                      subtexto,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
            IconButton(
              icon: Icon(
                context.esOscuro ? Icons.light_mode : Icons.dark_mode,
                color: context.texto,
              ),
              tooltip: context.esOscuro ? 'Modo día' : 'Modo noche',
              onPressed: Tema.alternar,
            ),
          PopupMenuButton<String>(
            offset: const Offset(0, 48), //El menu
            color: context.panel,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            
            onSelected: (valor){
              switch(valor){
                case 'Perfil':
                Navigator.push(context,
                MaterialPageRoute(builder: (_) => const DetallesusuarioPages()),
                );
                break;
                case 'Ajustes':
                // hacer ajustes
                break;
                case 'Salir':
                Sesion.cerrar();
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPages()),
                  (route) => false,
                ); //Vuelve al login
                break;
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'Perfil',
                child: Row(
                  children: [
                    Icon(Icons.person_4, color: context.texto),
                    SizedBox(width: 12),
                    Text('Mi perfil', style: TextStyle(color: context.texto)),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'Ajustes',
                child: Row(
                  children: [
                    Icon(Icons.settings, color: context.textoSuave),
                    SizedBox(width: 12),
                    Text('Ajustes', style: TextStyle(color: context.texto)),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'Salir',
                child: Row(
                  children: [
                    Icon(Icons.logout, color: Colors.redAccent),
                    SizedBox(width: 12),
                    Text('Cerrar sesión', style: TextStyle(color: Colors.redAccent)),
                  ],
                ),
              )
            ],
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  Text(
                    nombreUsuario,
                    style: TextStyle(
                      color: context.texto,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.account_circle, size: 32, color:Color.fromARGB(255, 120, 77, 194)),
                ],
              ),
              ),
          )
        ],
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _botonVisualizar(
                  'SELECCIONAR DÍAS',
                  () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_)=> const SeleccionarDiasPages()),
                    );
                  },
                  subtexto: 'Gestiona tus dias moscosos',
                  icono: Icons.touch_app,
                ),
                const SizedBox(height: 16),
                _botonVisualizar(
                  'SOLICITUDES',
                  () {
                  
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const SolicitudesPages()),
                    );
                  },
                  subtexto: 'Accede y gestiona tus peticiones',
                  icono: Icons.description,
                ),
                const SizedBox(height: 16),
                _botonVisualizar(
                  'CALENDARIO ESCOLAR',
                  () {

                    //Esto para pasar de una pagina a otra.

                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => CalendarioEscolar()));
                  },
                  subtexto: 'Visualiza el calendario escolar',
                  icono: Icons.calendar_month,
                ),
                const SizedBox(height: 16),
                _botonVisualizar(
                  'DATOS DEL CENTRO',
                  () {
                  },
                  subtexto: 'Revisa los datos de tu centro',
                  icono: Icons.attach_file,
                ),
              ],
            ),
          ),
        ),
      ),
      /*BARRA TAREAS */
      bottomNavigationBar: const BarraNavegacion(actual: Seccion.inicio),
    );
  }
}