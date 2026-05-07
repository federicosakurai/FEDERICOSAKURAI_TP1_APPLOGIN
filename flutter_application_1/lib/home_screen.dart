import 'package:flutter/material.dart';

class PantallaInicio extends StatelessWidget {
  const PantallaInicio({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Retorno al login'),
      ),

      body: const Center(
        child: Text(
          'Hola, iniciaste sesión',
          style: TextStyle(fontSize: 30),
        ),
      ),
    );
  }
}