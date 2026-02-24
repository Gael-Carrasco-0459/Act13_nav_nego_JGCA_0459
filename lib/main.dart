import 'package:flutter/material.dart';
import 'package:myapp/paginas/inicio.dart'; // Importamos las pantallas
import 'package:myapp/paginas/productos.dart';
import 'package:myapp/paginas/conocenos.dart';

void main() => runApp(const SpideySaurusApp());

class SpideySaurusApp extends StatelessWidget {
  const SpideySaurusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Spidey-Saurus',
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),    // En pagina1.dart
    ProductsScreen(), // En pagina2.dart
    AboutUsScreen(),  // En pagina3.dart
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Text('Spidey-Saurus', style: TextStyle(color: Colors.white)),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: Colors.yellow,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                NavBarItem(title: 'Inicio', isSelected: _selectedIndex == 0, onTap: () => _onItemTapped(0)),
                NavBarItem(title: 'Productos', isSelected: _selectedIndex == 1, onTap: () => _onItemTapped(1)),
                NavBarItem(title: 'Conócenos', isSelected: _selectedIndex == 2, onTap: () => _onItemTapped(2)),
              ],
            ),
          ),
          Expanded(child: _widgetOptions.elementAt(_selectedIndex)),
          // Footer
          Container(
            color: Colors.white,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Column(
              children: [
                Image.network(
                  'https://raw.githubusercontent.com/Gael-Carrasco-0459/Act10_disenio_pagina_JGCA_6J/refs/heads/main/%5BCITYPNG.COM%5DHD%20Jurassic%20Park%20Logo%20Transparent%20Background%20-%202000x2000.png',
                  height: 40,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, color: Colors.red),
                ),
                const SizedBox(height: 5),
                const Text('Jesus Gael Carrasco Avitia', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Widget de navegación (Movido fuera de private para ser usado en el main)
class NavBarItem extends StatefulWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;
  const NavBarItem({super.key, required this.title, required this.isSelected, required this.onTap});

  @override
  State<NavBarItem> createState() => _NavBarItemState();
}

class _NavBarItemState extends State<NavBarItem> {
  Color _textColor = Colors.black;
  @override
  Widget build(BuildContext context) {
    Color displayColor = widget.isSelected ? Colors.orange : _textColor;
    return MouseRegion(
      onEnter: (_) => setState(() => _textColor = Colors.orange),
      onExit: (_) => setState(() => _textColor = Colors.black),
      child: TextButton(
        onPressed: widget.onTap,
        child: Text(widget.title, style: TextStyle(color: displayColor, fontWeight: FontWeight.bold)),
      ),
    );
  }
}