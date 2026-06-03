import 'package:flutter/material.dart';
import 'package:space_clinic/agendar_consulta_page.dart';
import 'package:space_clinic/consultas_page.dart';
import 'package:space_clinic/exames_page.dart';
import 'package:space_clinic/inicio_page.dart';
import 'package:space_clinic/notificacoes_page.dart';
import 'package:space_clinic/receitas_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const InicioPage(),
    const ConsultasPage(),
    const ExamesPage(),
    const AgendarConsultaPage(),
    const ReceitasPage(),
  ];

  void _onSelectPage(int index) {
    setState(() {
      _selectedIndex = index;
    });
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF000A1E),
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: Icon(Icons.menu, color: Colors.white),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              "images/logo.png",
              height: 25,
              width: 25,
              color: Colors.white,
            ),
            SizedBox(width: 7),
            Text(
              "SpaceClinic",
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ],
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.notifications, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NotificacoesPage(),
                ),
              );
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            SizedBox(
              height: 70,
              child: DrawerHeader(
                decoration: BoxDecoration(color: Colors.white),
                child: Text(
                  "Menu",
                  style: TextStyle(color: Colors.black, fontSize: 24),
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text("Início"),
              onTap: () => _onSelectPage(0),
            ),
            ListTile(
              leading: Icon(Icons.assignment),
              title: Text("Consultas"),
              onTap: () => _onSelectPage(1),
            ),
            ListTile(
              leading: Icon(Icons.science),
              title: Text("Exames"),
              onTap: () => _onSelectPage(2),
            ),
            ListTile(
              leading: Icon(Icons.medical_information),
              title: Text("Agendar consultas"),
              onTap: () => _onSelectPage(3),
            ),
            ListTile(
              leading: Icon(Icons.receipt_long),
              title: Text("Receitas"),
              onTap: () => _onSelectPage(4),
            ),
          ],
        ),
      ),
      body: _screens[_selectedIndex],
    );
  }
}
