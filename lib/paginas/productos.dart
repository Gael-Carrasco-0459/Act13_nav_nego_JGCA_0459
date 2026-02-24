import 'package:flutter/material.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(20.0),
            child: Text('Juguetes', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
          ),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.75,
              children: const [
                DinoCard(imageUrl: 'https://raw.githubusercontent.com/Gael-Carrasco-0459/Act10_disenio_pagina_JGCA_6J/refs/heads/main/61IaH3HKgdL._AC_UF894%2C1000_QL80_.jpg', nombre: 'T-Rex'),
                DinoCard(imageUrl: 'https://raw.githubusercontent.com/Gael-Carrasco-0459/Act10_disenio_pagina_JGCA_6J/refs/heads/main/712-F1uIWBL.jpg', nombre: 'Triceratops'),
                DinoCard(imageUrl: 'https://raw.githubusercontent.com/Gael-Carrasco-0459/Act10_disenio_pagina_JGCA_6J/refs/heads/main/61YzH1ITNiS.jpg', nombre: 'Velociraptor'),
                DinoCard(imageUrl: 'https://raw.githubusercontent.com/Gael-Carrasco-0459/Act10_disenio_pagina_JGCA_6J/refs/heads/main/71nUD4SpNHL._AC_UF894%2C1000_QL80_.jpg', nombre: 'Brachiosaurus'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DinoCard extends StatelessWidget {
  final String imageUrl;
  final String nombre;
  const DinoCard({super.key, required this.imageUrl, required this.nombre});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.grey[900],
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Expanded(child: Image.network(imageUrl, width: double.infinity, fit: BoxFit.cover)),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(nombre, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 8, right: 8, bottom: 8),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                child: const Text('Comprar', style: TextStyle(color: Colors.white, fontSize: 12)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}