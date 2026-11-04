import 'package:flutter/material.dart';

class LoginPages extends StatefulWidget{
  const LoginPages({super.key});

  @override
  State<LoginPages> createState() => _LoginPageState();

}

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

  void _iniciarSesion(){
    if(_formKey.currentState!.validate()){

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Datos correctos')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.lock_outline,size: 80),
                  const SizedBox(height: 16),
                  const Text(
                    'Iniciar Sesion',
                    style: TextStyle(fontSize: 28,
                    fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 32),

                  TextFormField(
                    controller: _dniController,
                    keyboardType: TextInputType.text,
                    decoration: const InputDecoration(
                      labelText: 'Codigo',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value){
                      if(value == null || value.trim().isEmpty){
                        return 'Escribe tu codigo';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  TextFormField(
                    controller: _passwordController,
                    obscureText: _ocultarPassword,
                    decoration: InputDecoration(
                      labelText: 'Contraseña',
                      border: const OutlineInputBorder(),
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
                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: FilledButton(
                      onPressed: _iniciarSesion,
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