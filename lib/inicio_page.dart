import 'package:flutter/material.dart';
import 'package:space_clinic/agendar_consulta_page.dart';
import 'package:space_clinic/consultas_page.dart';
import 'package:space_clinic/exames_page.dart';
import 'package:space_clinic/meu_botao.dart';
import 'package:space_clinic/meu_card.dart';
import 'package:space_clinic/meu_header.dart';
import 'package:space_clinic/receitas_page.dart';

class InicioPage extends StatefulWidget {
  const InicioPage({super.key});

  @override
  State<InicioPage> createState() => _InicioPageState();
}

class _InicioPageState extends State<InicioPage> {
  bool confirmado = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF000A1E),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MeuHeader(
              titulo: "Olá, explorador!👋",
              subtitulo: "Como podemos cuidar de você hoje?",
            ),
            MeuCard(
              titulo: "Próxima Consulta Médica",
              subtitulo: "Agendada para amanhã às 10h",
              icone: Icons.medical_services,
              cor: Colors.blue,
              elemento: SizedBox(
                width: double.infinity,
                child: MeuBotao(
                  texto: confirmado ? "Confirmado" : "Confirmar",
                  onPressed: () {
                    setState(() {
                      confirmado = true;
                    });
                  },
                  cor: confirmado
                      ? const Color.fromARGB(255, 9, 0, 90)
                      : Colors.blue,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              "Acesso rápido",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: MeuBotao(
                    texto: "Agendar consulta",
                    icone: Icons.medical_information,
                    cor: Colors.blue,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AgendarConsultaPage(),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: MeuBotao(
                    texto: "Consultas",
                    icone: Icons.assignment,
                    cor: Colors.blue,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ConsultasPage(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: MeuBotao(
                    texto: "Exames",
                    icone: Icons.science,
                    cor: Colors.blue,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ExamesPage(),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: MeuBotao(
                    texto: "Receita",
                    icone: Icons.receipt_long,
                    cor: Colors.blue,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ReceitasPage(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              "Dicas de saúde",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
            MeuCard(
              titulo: "Hidrate-se",
              subtitulo: "Você sabia que seu corpo é composto por 70% de água?",
              icone: Icons.water_drop,
              cor: Colors.blue,
            ),
          ],
        ),
      ),
    );
  }
}
