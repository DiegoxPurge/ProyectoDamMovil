import 'package:flutter/material.dart';

class LoginPages extends StatelessWidget{
  const LoginPages({super.key});

  @override
  State<LoginPages> createState() => _LoginPageState();

}

class _LoginPageState extends State<LoginPages>{
  final _formKey = GlobalKey<FormState>();
  final _dniController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _ocultarPassword = true;
}