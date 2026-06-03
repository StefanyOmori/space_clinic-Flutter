import 'package:flutter/material.dart';
import 'package:space_clinic/meu_card.dart';
import 'package:space_clinic/meu_header.dart';

class ReceitasPage extends StatefulWidget {
  const ReceitasPage({super.key});

  @override
  State<ReceitasPage> createState() => _ReceitasPageState();
}

class _ReceitasPageState extends State<ReceitasPage> {
  String statusReceita1 = "Pendente";
  String statusReceita2 = "Visualizada";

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
              titulo: "Minhas Receitas",
              subtitulo: "Acompanhe suas prescrições médicas",
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView(
                children: [
                  MeuCard(
                    titulo: "Receita de Antibiótico",
                    subtitulo: "01 Jun 2026 • 09:00 AM",
                    icone: Icons.medical_services,
                    cor: Colors.grey,
                    elemento: Row(
                      children: [
                        Text(
                          statusReceita1,
                          style: TextStyle(
                            color: statusReceita1 == "Visualizada"
                                ? Colors.green
                                : Colors.orange,
                          ),
                        ),
                        const SizedBox(width: 16),
                        ElevatedButton(
                          onPressed: statusReceita1 == "Pendente"
                              ? () {
                                  setState(() {
                                    statusReceita1 = "Visualizada";
                                  });
                                }
                              : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: statusReceita1 == "Visualizada"
                                ? Colors.blue[900]
                                : Colors.blue[300],
                          ),
                          child: const Text("Confirmar"),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  MeuCard(
                    titulo: "Receita de Anti-inflamatório",
                    subtitulo: "20 Mai 2026 • 15:30 PM",
                    icone: Icons.medical_services,
                    cor: Colors.grey,
                    elemento: Row(
                      children: [
                        Text(
                          statusReceita2,
                          style: const TextStyle(color: Colors.green),
                        ),
                        const SizedBox(width: 16),
                        ElevatedButton(
                          onPressed: null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey,
                          ),
                          child: const Text("Confirmar"),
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
