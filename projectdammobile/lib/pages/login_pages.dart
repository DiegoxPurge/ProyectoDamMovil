import 'package:flutter/material.dart';

class LoginPages extends StatefulWidget{
  const LoginPages({super.key});

  @override
  State<LoginPages> createState() => _LoginPageState();

}

bool _botonAmarillo = false;

class _LoginPageState extends State<LoginPages>{
  final _formKey = GlobalKey<FormState>();
  final _dniController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _ocultarPassword = true;

  @override
  void dispose(){
    _dniController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

 Future<void> _iniciarSesion() async {
  setState(() => _botonAmarillo = true);

  if (_formKey.currentState!.validate()) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Datos correctos')),
    );
  }

  await Future.delayed(const Duration(seconds: 1));

  if (!mounted) return;
  setState(() => _botonAmarillo = false);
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
                    controller: _dniController,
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
                      if(value.length < 6){
                        return 'Minimo 6 caracteres';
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