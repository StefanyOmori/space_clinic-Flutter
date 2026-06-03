import 'package:flutter/material.dart';

class NotificacoesItem {
  final String titulo;
  final String mensagem;
  final IconData icon;
  bool naoVisualizado;

  NotificacoesItem({
    required this.titulo,
    required this.mensagem,
    required this.icon,
    this.naoVisualizado = false,
  });
}

List<NotificacoesItem> notificacoes = [
  NotificacoesItem(
    titulo: "Consulta agendada",
    mensagem: "Dr. Luna Silva - 10:30 AM",
    icon: Icons.calendar_today,
    naoVisualizado: false,
  ),
  NotificacoesItem(
    titulo: "Resultado disponível",
    mensagem: "Seu exame já pode ser visualizado.",
    icon: Icons.description,
    naoVisualizado: true,
  ),
  NotificacoesItem(
    titulo: "Nova mensagem",
    mensagem: "Você recebeu uma mensagem médica.",
    icon: Icons.chat,
    naoVisualizado: false,
  ),
  NotificacoesItem(
    titulo: "Lembrete de medicamento",
    mensagem: "Tomar Losartana às 20h.",
    icon: Icons.medication,
    naoVisualizado: true,
  ),
];
