import 'package:flutter/material.dart';
import 'package:space_clinic/meu_card.dart';
import 'package:space_clinic/notificacoes_item.dart';

class NotificacoesPage extends StatefulWidget {
  const NotificacoesPage({super.key});

  @override
  State<NotificacoesPage> createState() => _NotificacoesPageState();
}

class _NotificacoesPageState extends State<NotificacoesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF000A1E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF000A1E),
        title: const Text(
          "Notificações",
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: ListView.builder(
          itemCount: notificacoes.length,
          itemBuilder: (context, index) {
            final notif = notificacoes[index];

            final corStatus = notif.naoVisualizado ? Colors.blue : Colors.grey;
            final iconeStatus = notif.naoVisualizado
                ? Icons.notifications_active
                : Icons.check_circle;

            return Column(
              children: [
                MeuCard(
                  titulo: notif.titulo,
                  subtitulo: notif.mensagem,
                  icone: notif.icon,
                  cor: corStatus,
                  elemento: Row(
                    children: [
                      Icon(iconeStatus, color: corStatus),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: () => _toggleVisualizacao(index),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: corStatus,
                          foregroundColor: Colors.white,
                        ),
                        child: Text(
                          notif.naoVisualizado ? "Marcar como lida" : "Lida",
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
              ],
            );
          },
        ),
      ),
    );
  }

  void _toggleVisualizacao(int index) {
    setState(() {
      notificacoes[index].naoVisualizado = !notificacoes[index].naoVisualizado;
    });
  }
}
