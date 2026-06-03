import 'package:flutter/material.dart';

class MeuCard extends StatelessWidget {
  final String titulo;
  final String subtitulo;
  final IconData icone;
  final Color cor;
  final Widget? elemento;

  const MeuCard({
    super.key,
    required this.titulo,
    required this.subtitulo,
    required this.icone,
    this.cor = Colors.blue,
    this.elemento,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icone, color: cor, size: 32),
                const SizedBox(width: 8),
                Text(
                  titulo,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              subtitulo,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            if (elemento != null) ...[const SizedBox(height: 12), elemento!],
          ],
        ),
      ),
    );
  }
}
