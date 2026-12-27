import 'package:flutter/material.dart';
import 'transferencias_screen.dart';
import 'depositos_screen.dart';

class MainTabs extends StatefulWidget {
  const MainTabs({super.key});
  @override
  State<MainTabs> createState() => _MainTabsState();
}

class _MainTabsState extends State<MainTabs> {
  int _i = 0;
  final _pages = const [TransferenciasScreen(), DepositosScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _i, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _i,
        onTap: (v) => setState(() => _i = v),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.swap_horiz), label: 'Transferencias'),
          BottomNavigationBarItem(icon: Icon(Icons.savings), label: 'Depósitos'),
        ],
      ),
    );
  }
}
