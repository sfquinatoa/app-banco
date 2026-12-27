import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'alerts.dart';

class DepositosScreen extends StatefulWidget {
  const DepositosScreen({super.key});
  @override
  State<DepositosScreen> createState() => _DepositosScreenState();
}

class _DepositosScreenState extends State<DepositosScreen> {
  static const _url = 'https://jritsqmet.github.io/web-api/depositos.json';
  late Future<List<dynamic>> _futuro;

  @override
  void initState() {
    super.initState();
    _futuro = _cargar();
  }

  Future<List<dynamic>> _cargar() async {
    final r = await http.get(Uri.parse(_url));
    if (r.statusCode != 200) throw Exception('HTTP ${r.statusCode}');
    return jsonDecode(utf8.decode(r.bodyBytes)) as List<dynamic>;
  }

  void _detalle(Map d) {
    final o = d['origen'] ?? {};
    final de = d['destino'] ?? {};
    final det = d['detalles'] ?? {};
    mostrarAlerta(
      context,
      'Depósito ${d['id']}',
      'Banco: ${d['banco']}\nMonto: \$${d['monto']}\nFecha: ${d['fecha']}\n\n'
      'Origen: ${o['nombre']} (${o['tipo_cuenta']})\nCuenta: ${o['número_cuenta']}\n\n'
      'Destino: ${de['nombre']} (${de['tipo_cuenta']})\nCuenta: ${de['número_cuenta']}\n\n'
      'Método: ${det['método_pago']}\nEstado: ${det['estado']}',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Depósitos')),
      body: FutureBuilder<List<dynamic>>(
        future: _futuro,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(child: Text('No se pudo cargar la API: ${snap.error}'));
          }
          final data = snap.data!;
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (_, i) {
              final d = data[i] as Map;
              final img = d['detalles']?['imagen_comprobante'] as String?;
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: SizedBox(
                    width: 56,
                    height: 56,
                    child: img == null
                        ? const Icon(Icons.account_balance)
                        : Image.network(img,
                            fit: BoxFit.contain,
                            errorBuilder: (_, __, ___) => const Icon(Icons.broken_image)),
                  ),
                  title: Text('${d['banco']}', style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('\$${d['monto']}',
                      style: const TextStyle(color: Colors.green, fontSize: 16)),
                  onTap: () => _detalle(d),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
