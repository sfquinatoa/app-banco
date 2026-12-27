import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.account_balance, size: 80, color: Colors.green),
            const SizedBox(height: 12),
            const Text('Banco App',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
            const SizedBox(height: 32),
            FilledButton(
                onPressed: () => Navigator.pushNamed(context, '/login'),
                child: const Text('Iniciar sesión')),
            const SizedBox(height: 12),
            OutlinedButton(
                onPressed: () => Navigator.pushNamed(context, '/registro'),
                child: const Text('Registrarse')),
            const SizedBox(height: 40),
            const Text('Desarrollador: Fernando Quinatoa\nGitHub: @sfquinatoa',
                textAlign: TextAlign.center, style: TextStyle(color: Colors.black54)),
          ],
        ),
      ),
    );
  }
}
