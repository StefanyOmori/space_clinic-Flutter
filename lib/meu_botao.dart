import 'package:flutter/material.dart';

class MeuBotao extends StatelessWidget {
  final String texto;
  final IconData? icone;
  final VoidCallback onPressed;
  final Color cor;

  const MeuBotao({
    super.key,
    required this.texto,
    required this.onPressed,
    this.cor = Colors.blue,
    this.icone,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: cor,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icone != null) ...[
            Icon(icone, size: 20, color: Colors.white),
            const SizedBox(width: 8),
          ],
          Text(
            texto,
            style: const TextStyle(fontSize: 16, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
