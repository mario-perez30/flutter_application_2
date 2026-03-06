import 'package:flutter/material.dart';
import 'welcome_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Controladores para capturar el texto de los inputs 
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passController = TextEditingController();

  void _validateLogin() {
    // Solo abre si el usuario es "Usuario" y la clave "12345" 
    if (_userController.text == "Mario" && _passController.text == "12345") {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const WelcomePage()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Credenciales incorrectas")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login Page")),
      body: SingleChildScrollView(
        child: Column( // Uso de widgets de diseño 
          children: [
            const SizedBox(height: 60),
            const FlutterLogo(size: 80),
            const Text("Flutter", style: TextStyle(fontSize: 35, color: Colors.grey)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
              child: Column(
                children: [
                  TextField(
                    controller: _userController,
                    decoration: const InputDecoration(hintText: 'Email'),
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    controller: _passController,
                    obscureText: true,
                    decoration: const InputDecoration(hintText: 'Password'),
                  ),
                  const SizedBox(height: 10),
                  const Text("Forgot Password", style: TextStyle(color: Colors.blue)),
                  const SizedBox(height: 30),
                  // Botón de Login 
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _validateLogin,
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                      ),
                      child: const Text("Login", style: TextStyle(fontSize: 18)),
                    ),
                  ),
                  const SizedBox(height: 50),
                  const Text("New User? Create Account"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}