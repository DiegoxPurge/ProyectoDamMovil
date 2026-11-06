import 'package:flutter/material.dart';

class HomePages extends StatefulWidget{
  const HomePages ({super.key});

  @override
  State<HomePages> createState() => _homePageState();
}

class _homePageState extends State<HomePages>{
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: const Color.fromARGB(228, 0, 0, 0),
    );
  }

}