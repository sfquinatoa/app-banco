import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'alerts.dart';

class RegistroScreen extends StatefulWidget {
  const RegistroScreen({super.key});
  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  final _email = TextEditingController();
  final _pass = TextEditingController();
  bool _cargando = false;

  Future<void> _registrar() async {
    if (_email.text.trim().isEmpty || _pass.text.isEmpty) {
      return mostrarAlerta(context, 'Campos vacíos', 'Ingresa correo y contraseña.');
    }
    setState(() => _cargando = true);
    try {
      await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: _email.text.trim(), password: _pass.text);
      if (!mounted) return;
      await mostrarAlerta(context, 'Registro exitoso', 'Tu cuenta fue creada.');
      if (!mounted) return;
      Navigator.pushNamedAndRemoveUntil(context, '/main', (_) => false);
    } on FirebaseAuthException catch (e) {
      if (mounted) await mostrarAlerta(context, 'Error al registrarse', mensajeAuth(e));
    } finally {
      if (mounted) setState(() => _cargando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          TextField(
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(labelText: 'Correo', border: OutlineInputBorder())),
          const SizedBox(height: 12),
          TextField(
              controller: _pass,
              obscureText: true,
              decoration: const InputDecoration(
                  labelText: 'Contraseña (mín. 6)', border: OutlineInputBorder())),
          const SizedBox(height: 20),
          SizedBox(
              width: double.infinity,
              child: FilledButton(
                  onPressed: _cargando ? null : _registrar, child: const Text('Registrarme'))),
        ]),
      ),
    );
  }
}
