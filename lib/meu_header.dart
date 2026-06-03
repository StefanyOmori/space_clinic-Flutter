import 'package:flutter/material.dart';

class MeuHeader extends StatelessWidget {
  final String titulo;
  final String subtitulo;

  const MeuHeader({super.key, required this.titulo, required this.subtitulo});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            titulo,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        SizedBox(height: 4),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            subtitulo,
            style: TextStyle(fontSize: 16, color: Colors.white70),
          ),
        ),
        SizedBox(height: 18),
      ],
    );
  }
}
