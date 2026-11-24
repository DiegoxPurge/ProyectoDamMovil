import 'package:flutter/material.dart';
import 'package:projectdammobile/pages/home_pages.dart';
import 'package:projectdammobile/services/auth_service.dart';
import 'package:projectdammobile/services/sesion.dart';

class LoginPages extends StatefulWidget{
  const LoginPages({super.key});

  @override
  State<LoginPages> createState() => _LoginPageState();

}


class _LoginPageState extends State<LoginPages>{
  final _formKey = GlobalKey<FormState>();
  final _codigoController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _ocultarPassword = true;
  bool _botonAmarillo = false;

  @override
  void dispose(){
    _codigoController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

 Future<void> _iniciarSesion() async {
    if (!_formKey.currentState!.validate()) return;

  setState(() => _botonAmarillo = true);

  try {
        final profesor = await AuthService().login(
      _codigoController.text.trim(),
      _passwordController.text,
    );
    Sesion.profesor = profesor;

    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomePages()),
    );
  } catch (e) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
    );
  } finally {
    if (mounted) setState(() => _botonAmarillo = false);
  }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(228, 0, 0, 0),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/images/logete.png',
                  height: 120,
                  fit: BoxFit.contain,),
                  const SizedBox(height: 16),
                  const Text(
                    
                    'Acceso a Profesor',
                    style: TextStyle(fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
                  
                  ),
                  const Text(
                                      'Accede con codigo y contraseña',
                                      style: TextStyle(fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: Color.fromARGB(255, 158, 154, 154),
                                    ),
                  ),
                  const SizedBox(height: 32),
                  

                  TextFormField(
                    controller: _codigoController,
                    style: const TextStyle(color: Colors.white),
                    keyboardType: TextInputType.text,
                    decoration: const InputDecoration(
                      labelText: 'Codigo',
                      labelStyle: TextStyle(color: Colors.white),
                      floatingLabelStyle: TextStyle(color: Colors.white),
                      border: const OutlineInputBorder(),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white)
                      )
                    ),
                    validator: (value){
                      if(value == null || value.trim().isEmpty){
                        return 'Escribe tu codigo';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),


                  

                  TextFormField(
                    controller: _passwordController,
                    obscureText: _ocultarPassword,
                    style: const TextStyle(color: Colors.white),
                    cursorColor: Colors.white,
                    decoration: InputDecoration(
                      labelText: 'Contraseña',
                      labelStyle: TextStyle(color: Colors.white),
                      border: const OutlineInputBorder(),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white, width: 2),
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _ocultarPassword ? Icons.visibility_off : Icons.visibility,
                          color: Colors.white,
                        ),
                        onPressed: (){
                          setState(() {
                            _ocultarPassword = !_ocultarPassword;
                          });
                        },
                      )
                    ),
                    validator: (value){
                      if (value == null || value.isEmpty){
                        return 'Escribe tu contraseña';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: FilledButton(
                      onPressed: _iniciarSesion,
                      style: FilledButton.styleFrom(
                        backgroundColor:  _botonAmarillo ? const Color.fromARGB(255, 240, 145, 4) : Colors.deepPurple,
                        foregroundColor: _botonAmarillo ? Colors.black : Colors.white,
                        
                      ),
                      child: const Text('Entrar'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}