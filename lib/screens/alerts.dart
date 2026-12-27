import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

Future<void> mostrarAlerta(BuildContext context, String titulo, String mensaje) {
  return showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: Text(titulo),
      content: SingleChildScrollView(child: Text(mensaje)),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
    ),
  );
}

String mensajeAuth(FirebaseAuthException e) {
  switch (e.code) {
    case 'invalid-email':
      return 'El correo no tiene un formato válido.';
    case 'weak-password':
      return 'La contraseña debe tener al menos 6 caracteres.';
    case 'email-already-in-use':
      return 'Ya existe una cuenta con ese correo.';
    case 'user-not-found':
    case 'wrong-password':
    case 'invalid-credential':
      return 'Correo o contraseña incorrectos.';
    case 'too-many-requests':
      return 'Demasiados intentos. Intenta más tarde.';
    case 'network-request-failed':
      return 'Sin conexión a internet.';
    default:
      return 'Error de autenticación: ${e.code}';
  }
}
