import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'alerts.dart';

class TransferenciasScreen extends StatefulWidget {
  const TransferenciasScreen({super.key});
  @override
  State<TransferenciasScreen> createState() => _TransferenciasScreenState();
}

class _TransferenciasScreenState extends State<TransferenciasScreen> {
  final _id = TextEditingController();
  final _dest = TextEditingController();
  final _monto = TextEditingController();

  Future<void> _guardar() async {
    final valor = double.tryParse(_monto.text.replaceAll(',', '.'));
    if (_id.text.trim().isEmpty || _dest.text.trim().isEmpty || valor == null || valor <= 0) {
      return mostrarAlerta(
          context, 'Datos inválidos', 'Completa todos los campos con un monto mayor a 0.');
    }
    try {
      await FirebaseFirestore.instance.collection('transferencias').add({
        'idTransferencia': _id.text.trim(),
        'destinatario': _dest.text.trim(),
        'monto': valor,
        'usuario': FirebaseAuth.instance.currentUser?.email,
        'fecha': FieldValue.serverTimestamp(),
      });
      if (!mounted) return;
      await mostrarAlerta(context, 'Transferencia guardada',
          'Se guardó la transferencia de \$${valor.toStringAsFixed(2)} a ${_dest.text.trim()}.');
      _id.clear();
      _dest.clear();
      _monto.clear();
    } catch (e) {
      if (mounted) await mostrarAlerta(context, 'Error al guardar', e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transferencias')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          TextField(
              controller: _id,
              decoration: const InputDecoration(
                  labelText: 'ID de transferencia', border: OutlineInputBorder())),
          const SizedBox(height: 12),
          TextField(
              controller: _dest,
              decoration: const InputDecoration(
                  labelText: 'Nombre del destinatario', border: OutlineInputBorder())),
          const SizedBox(height: 12),
          TextField(
              controller: _monto,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                  labelText: 'Monto a transferir', border: OutlineInputBorder())),
          const SizedBox(height: 20),
          SizedBox(
              width: double.infinity,
              child: FilledButton(onPressed: _guardar, child: const Text('Guardar'))),
        ]),
      ),
    );
  }
}
