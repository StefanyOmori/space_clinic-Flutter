import 'package:flutter/material.dart';
import 'package:space_clinic/meu_card.dart';
import 'package:space_clinic/meu_header.dart';

class ExamesPage extends StatefulWidget {
  const ExamesPage({super.key});

  @override
  State<ExamesPage> createState() => _ExamesPageState();
}

class _ExamesPageState extends State<ExamesPage> {
  String filtro = "Todas";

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
              titulo: "Meus Exames",
              subtitulo: "Acompanhe seus resultados",
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => setState(() => filtro = "Todas"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: filtro == "Todas"
                        ? Colors.blue
                        : Colors.grey,
                  ),
                  child: const Text("Todas"),
                ),
                ElevatedButton(
                  onPressed: () => setState(() => filtro = "Resultados"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: filtro == "Resultados"
                        ? Colors.blue
                        : Colors.grey,
                  ),
                  child: const Text("Resultados"),
                ),
                ElevatedButton(
                  onPressed: () => setState(() => filtro = "Pendentes"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: filtro == "Pendentes"
                        ? Colors.blue
                        : Colors.grey,
                  ),
                  child: const Text("Pendentes"),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView(
                children: [
                  if (filtro == "Todas" || filtro == "Resultados")
                    MeuCard(
                      titulo: "Hemograma Completo",
                      subtitulo: "15 Mar 2020 • 10:30 AM",
                      icone: Icons.biotech,
                      cor: Colors.grey,
                      elemento: const Text(
                        "Normal",
                        style: TextStyle(color: Colors.green),
                      ),
                    ),
                  if (filtro == "Todas" || filtro == "Resultados")
                    const SizedBox(height: 12),
                  if (filtro == "Todas" || filtro == "Resultados")
                    MeuCard(
                      titulo: "Raio-X de Tórax",
                      subtitulo: "15 Mar 2020 • 10:30 AM",
                      icone: Icons.image,
                      cor: Colors.grey,
                      elemento: const Text(
                        "Alteração",
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  if (filtro == "Todas" || filtro == "Resultados")
                    const SizedBox(height: 12),
                  if (filtro == "Todas" || filtro == "Resultados")
                    MeuCard(
                      titulo: "Eletrocardiograma",
                      subtitulo: "15 Mar 2020 • 10:30 AM",
                      icone: Icons.monitor_heart,
                      cor: Colors.grey,
                      elemento: const Text(
                        "Normal",
                        style: TextStyle(color: Colors.green),
                      ),
                    ),
                  if (filtro == "Todas" || filtro == "Pendentes")
                    const SizedBox(height: 12),
                  if (filtro == "Todas" || filtro == "Pendentes")
                    MeuCard(
                      titulo: "Exame de Sangue",
                      subtitulo: "20 Mar 2020 • 09:00 AM",
                      icone: Icons.water_drop,
                      cor: Colors.grey,
                      elemento: const Text(
                        "Pendente",
                        style: TextStyle(color: Colors.orange),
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
