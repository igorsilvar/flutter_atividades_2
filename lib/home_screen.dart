import 'package:flutter/material.dart';
import 'custom_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A4A8D), // Azul escuro do CDT
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {
            // Ação para o menu
          },
        ),
        title: const Text(
          'CDT',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.notifications, color: Colors.white, size: 28),
                onPressed: () {
                  // Ação para as notificações
                },
              ),
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 16,
                    minHeight: 16,
                  ),
                  child: const Text(
                    '1',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              )
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: CircleAvatar(
              backgroundColor: Colors.white,
              radius: 16,
              child: Icon(
                Icons.person,
                color: Colors.grey[400],
                size: 28,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: const [
            CustomCard(
              title: 'CONDUTOR',
              subtitle: 'Gerencie sua\nhabilitação',
              iconData: Icons.drive_eta,
              color: Color(0xFF1E8C4E), // Verde
            ),
            SizedBox(height: 16),
            CustomCard(
              title: 'VEÍCULOS',
              subtitle: 'Acesso ao CRLV-e,\nvenda digital',
              iconData: Icons.directions_car,
              color: Color(0xFFF2C94C), // Amarelo
            ),
            SizedBox(height: 16),
            CustomCard(
              title: 'INFRAÇÕES',
              subtitle: 'Visualize e pague infrações\ncom até 40% de desconto',
              iconData: Icons.warning_rounded, // Ícone similar
              color: Color(0xFF0A4A8D), // Azul escuro
            ),
            SizedBox(height: 16),
            CustomCard(
              title: 'EDUCAÇÃO',
              subtitle: 'Conheça nossas\ncampanhas e projetos',
              iconData: Icons.school, // Ícone similar
              color: Color(0xFF2D9CDB), // Azul claro
            ),
          ],
        ),
      ),
    );
  }
}