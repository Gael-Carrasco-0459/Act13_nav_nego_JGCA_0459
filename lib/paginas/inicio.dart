import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      width: double.infinity,
      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 40),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                '¡Bienvenido a Spidey-Saurus! Descubre nuestra increíble colección de juguetes prehistóricos.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white, fontSize: 18, height: 1.5),
              ),
            ),
            const SizedBox(height: 50),
            Image.network(
              'https://raw.githubusercontent.com/Gael-Carrasco-0459/Act13_nav_nego_JGCA_0459/refs/heads/main/Jurassic-Outfitters-in-Universals-Islands-of-Adventure.jpg',
              width: 500,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
    );
  }
}