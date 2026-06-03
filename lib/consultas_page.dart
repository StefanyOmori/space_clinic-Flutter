import 'package:flutter/material.dart';
import 'package:space_clinic/meu_card.dart';
import 'package:space_clinic/meu_header.dart';

class ConsultasPage extends StatefulWidget {
  const ConsultasPage({super.key});

  @override
  State<ConsultasPage> createState() => _ConsultasPageState();
}

class _ConsultasPageState extends State<ConsultasPage> {
  String statusConsulta = "Agendada";
  String escolha = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF000A1E),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MeuHeader(
              titulo: "Consultas",
              subtitulo: "Gerencie seus agendamentos",
            ),
            Expanded(
              child: ListView(
                children: [
                  MeuCard(
                    titulo: "Dr. Luan Silva - Cardiologista",
                    subtitulo: "20 Mai • 10:30 AM",
                    icone: Icons.medical_services,
                    cor: Colors.blue,
                    elemento: Row(
                      children: [
                        Text(
                          statusConsulta,
                          style: TextStyle(
                            color: statusConsulta == "Confirmado"
                                ? Colors.green
                                : statusConsulta == "Cancelada"
                                ? Colors.red
                                : Colors.blue,
                          ),
                        ),
                        const SizedBox(width: 16),
                        ElevatedButton(
                          onPressed: escolha.isEmpty
                              ? () {
                                  setState(() {
                                    escolha = "confirmar";
                                    statusConsulta = "Confirmado";
                                  });
                                }
                              : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: escolha == "confirmar"
                                ? Colors.blue[900]
                                : Colors.blue[300],
                          ),
                          child: const Text("Confirmar"),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: escolha.isEmpty
                              ? () {
                                  setState(() {
                                    escolha = "cancelar";
                                    statusConsulta = "Cancelada";
                                  });
                                }
                              : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: escolha == "cancelar"
                                ? Colors.blue[900]
                                : Colors.blue[300],
                          ),
                          child: const Text("Cancelar"),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  MeuCard(
                    titulo: "Dr. Orion Martins - Clínico Geral",
                    subtitulo: "02 Mai • 09:00 AM",
                    icone: Icons.medical_services,
                    cor: Colors.grey,
                    elemento: Row(
                      children: [
                        const Text(
                          "Concluída",
                          style: TextStyle(color: Colors.green),
                        ),
                        const SizedBox(width: 16),
                        ElevatedButton(
                          onPressed: null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey,
                          ),
                          child: const Text("Confirmar"),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey,
                          ),
                          child: const Text("Cancelar"),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  MeuCard(
                    titulo: "Dra. Estela Rocha - Dermatologista",
                    subtitulo: "15 Abr • 15:30 PM",
                    icone: Icons.medical_services,
                    cor: Colors.grey,
                    elemento: Row(
                      children: [
                        const Text(
                          "Concluída",
                          style: TextStyle(color: Colors.green),
                        ),
                        const SizedBox(width: 16),
                        ElevatedButton(
                          onPressed: null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey,
                          ),
                          child: const Text("Confirmar"),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey,
                          ),
                          child: const Text("Cancelar"),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  MeuCard(
                    titulo: "Dr. André Busher - Cardiologista",
                    subtitulo: "10 Mai • 08:30 AM",
                    icone: Icons.medical_services,
                    cor: Colors.grey,
                    elemento: Row(
                      children: [
                        const Text(
                          "Concluída",
                          style: TextStyle(color: Colors.green),
                        ),
                        const SizedBox(width: 16),
                        ElevatedButton(
                          onPressed: null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey,
                          ),
                          child: const Text("Confirmar"),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey,
                          ),
                          child: const Text("Cancelar"),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
