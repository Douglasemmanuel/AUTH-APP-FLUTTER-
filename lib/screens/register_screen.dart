import 'package:flutter/material.dart';

class Registerscreen extends StatelessWidget {
  const Registerscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:Text('Register Screen'),
        centerTitle: true,
      ),
      body: Center(
        child: Text('Register Screen'),
        ),
    );
  }
}