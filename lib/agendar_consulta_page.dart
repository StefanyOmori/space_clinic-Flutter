import 'package:flutter/material.dart';
import 'package:space_clinic/meu_header.dart';

class AgendarConsultaPage extends StatefulWidget {
  const AgendarConsultaPage({super.key});

  @override
  State<AgendarConsultaPage> createState() => _AgendarConsultaPageState();
}

class _AgendarConsultaPageState extends State<AgendarConsultaPage> {
  String diaSelecionado = "";
  String horarioSelecionado = "";
  String especialidadeSelecionada = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF000A1E),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MeuHeader(
                titulo: "Agendar Consulta",
                subtitulo: "Escolha dia, horário e especialidade",
              ),
              const SizedBox(height: 16),

              const Text(
                "Escolha o dia:",
                style: TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  _botaoOpcao("20 Mai", diaSelecionado == "20 Mai", () {
                    setState(() => diaSelecionado = "20 Mai");
                  }),
                  const SizedBox(width: 8),
                  _botaoOpcao("21 Mai", diaSelecionado == "21 Mai", () {
                    setState(() => diaSelecionado = "21 Mai");
                  }),
                  const SizedBox(width: 8),
                  _botaoOpcao("22 Mai", diaSelecionado == "22 Mai", () {
                    setState(() => diaSelecionado = "22 Mai");
                  }),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  _botaoOpcao("23 Mai", diaSelecionado == "23 Mai", () {
                    setState(() => diaSelecionado = "23 Mai");
                  }),
                  const SizedBox(width: 8),
                  _botaoOpcao("24 Mai", diaSelecionado == "24 Mai", () {
                    setState(() => diaSelecionado = "24 Mai");
                  }),
                ],
              ),

              const SizedBox(height: 20),
              const Text(
                "Escolha o horário:",
                style: TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  _botaoOpcao("08:00", horarioSelecionado == "08:00", () {
                    setState(() => horarioSelecionado = "08:00");
                  }),
                  const SizedBox(width: 8),
                  _botaoOpcao("10:30", horarioSelecionado == "10:30", () {
                    setState(() => horarioSelecionado = "10:30");
                  }),
                  const SizedBox(width: 8),
                  _botaoOpcao("13:00", horarioSelecionado == "13:00", () {
                    setState(() => horarioSelecionado = "13:00");
                  }),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  _botaoOpcao("15:30", horarioSelecionado == "15:30", () {
                    setState(() => horarioSelecionado = "15:30");
                  }),
                  const SizedBox(width: 8),
                  _botaoOpcao("17:00", horarioSelecionado == "17:00", () {
                    setState(() => horarioSelecionado = "17:00");
                  }),
                ],
              ),

              const SizedBox(height: 20),
              const Text(
                "Escolha a especialidade:",
                style: TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  _botaoOpcao(
                    "Cardiologista",
                    especialidadeSelecionada == "Cardiologista",
                    () {
                      setState(
                        () => especialidadeSelecionada = "Cardiologista",
                      );
                    },
                  ),
                  const SizedBox(width: 8),
                  _botaoOpcao(
                    "Dermatologista",
                    especialidadeSelecionada == "Dermatologista",
                    () {
                      setState(
                        () => especialidadeSelecionada = "Dermatologista",
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  _botaoOpcao(
                    "Clínico Geral",
                    especialidadeSelecionada == "Clínico Geral",
                    () {
                      setState(
                        () => especialidadeSelecionada = "Clínico Geral",
                      );
                    },
                  ),
                  const SizedBox(width: 8),
                  _botaoOpcao(
                    "Ortopedista",
                    especialidadeSelecionada == "Ortopedista",
                    () {
                      setState(() => especialidadeSelecionada = "Ortopedista");
                    },
                  ),
                  const SizedBox(width: 8),
                  _botaoOpcao(
                    "Pediatra",
                    especialidadeSelecionada == "Pediatra",
                    () {
                      setState(() => especialidadeSelecionada = "Pediatra");
                    },
                  ),
                ],
              ),

              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "Consulta marcada: $diaSelecionado às $horarioSelecionado com $especialidadeSelecionada",
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text("Finalizar"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _botaoOpcao(String texto, bool selecionado, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: selecionado ? Colors.blue : Colors.grey,
        foregroundColor: Colors.white,
      ),
      child: Text(texto),
    );
  }
}
