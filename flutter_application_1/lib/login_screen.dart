import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'custom_textfield.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  TextEditingController mailController = TextEditingController();
  TextEditingController passController = TextEditingController();

  void iniciarSesion() {

    if (mailController.text.isEmpty || passController.text.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Debes completar todos los campos'),
          backgroundColor: Colors.red,
        ),
      );

    } else if (!mailController.text.contains('@')) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('El mail debe contener @'),
          backgroundColor: Colors.red,
        ),
      );

    } else if (!mailController.text.contains('.')) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('El mail debe contener .'),
          backgroundColor: Colors.red,
        ),
      );

    } else if (
      mailController.text == 'federicosakurai@gmail.com' &&
      passController.text == '123456'
    ) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Has iniciado sesión'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const PantallaInicio(),
        ),
      );

    } else {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Mail o contraseña incorrecto'),
          backgroundColor: Colors.red,
        ),
      );

    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              'Iniciar sesión',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 50),

            CustomTextField(
              controller: mailController,
              texto: 'Escribí tu mail',
            ),

            const SizedBox(height: 20),

            CustomTextField(
              controller: passController,
              texto: 'Escribí tu contraseña',
              esPassword: true,
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: iniciarSesion,
              child: const Text("Ingreso"),
            ),
          ],
        ),
      ),
    );
  }
}